# frozen_string_literal: true
require "test_helper"
require "open3"
require "tmpdir"

describe "script/prepareStaticShell.sh" do
  let(:placeholder) { "https://ASSETHOSTPLACEHOLDER.invalid/" }

  # The script works out its root (and so where public/assets is) from its own location, so run a copy of it and of the
  # script it calls in a throwaway root, rather than touching this checkout's public/assets.
  def with_root
    Dir.mktmpdir do |root|
      FileUtils.mkdir_p(File.join(root, "script"))
      %w[prepareStaticShell.sh substituteAssetsHost.sh].each do |name|
        FileUtils.cp(Rails.root.join("script", name), File.join(root, "script", name))
      end

      write_build(File.join(root, "build"))
      yield root
    end
  end

  def write_build(build, entry: "entry-1.js")
    FileUtils.rm_rf(build)
    FileUtils.mkdir_p(File.join(build, "assets"))
    File.write(File.join(build, "index.html"), %(<script src="#{placeholder}assets/#{entry}"></script>))
    File.write(File.join(build, "assets", entry), "export default 1")
    File.write(File.join(build, "assets", "shared.js"), "export default 2")
  end

  def prepare(root, host: "", shell: File.join(root, "tmp", "static-shell"))
    Open3.capture3(File.join(root, "script", "prepareStaticShell.sh"), File.join(root, "build"), shell, host)
  end

  def shell_dir(root)
    File.join(root, "tmp", "static-shell")
  end

  def assets_dir(root)
    File.join(root, "public", "assets")
  end

  # (compared by real path, because a temporary directory can be under a symlink, as on macOS)
  def assert_printed_shell_dir(root, out)
    assert_equal File.realpath(shell_dir(root)), File.realpath(out.strip.delete_prefix("STATIC_SHELL_DIR="))
  end

  # Neither the temporary directories nor the ones set aside for the swap should outlive the script
  def leftovers(root)
    Dir.glob(File.join(root, "{tmp,public}", "*")).grep(/\.(new|old)\./)
  end

  it "makes the shell with the assets host substituted, and fills public/assets" do
    with_root do |root|
      out, err, status = prepare(root, host: "assets.example.com")

      assert status.success?, err
      assert_printed_shell_dir root, out
      assert_includes File.read(File.join(shell_dir(root), "index.html")),
                      "https://assets.example.com/assets/entry-1.js"
      assert_equal "export default 1", File.read(File.join(assets_dir(root), "entry-1.js"))
      assert_equal "export default 2", File.read(File.join(assets_dir(root), "shared.js"))
      assert_empty leftovers(root)
    end
  end

  it "leaves the directories completely alone when nothing has changed" do
    with_root do |root|
      prepare(root, host: "assets.example.com")
      long_ago = Time.utc(2000, 1, 1)
      installed = [File.join(shell_dir(root), "index.html"), File.join(assets_dir(root), "entry-1.js")]
      installed.each { |path| File.utime(long_ago, long_ago, path) }

      out, err, status = prepare(root, host: "assets.example.com")

      assert status.success?, err
      assert_printed_shell_dir root, out
      # (a rebuild would have rewritten these, with the build's modification times)
      installed.each { |path| assert_equal long_ago, File.mtime(path).utc, path }
      assert_empty leftovers(root)
    end
  end

  it "replaces what is there when the build changes, dropping the files it no longer has" do
    with_root do |root|
      prepare(root)
      write_build(File.join(root, "build"), entry: "entry-2.js")

      _out, err, status = prepare(root)

      assert status.success?, err
      assert_includes File.read(File.join(shell_dir(root), "index.html")), "/assets/entry-2.js"
      assert_equal %w[entry-2.js shared.js], Dir.children(assets_dir(root)).sort
      assert_equal %w[entry-2.js shared.js], Dir.children(File.join(shell_dir(root), "assets")).sort
      assert_empty leftovers(root)
    end
  end

  it "replaces what is there when only the assets host changes" do
    with_root do |root|
      prepare(root, host: "old.example.com")

      _out, err, status = prepare(root, host: "new.example.com")

      assert status.success?, err
      html = File.read(File.join(shell_dir(root), "index.html"))
      assert_includes html, "https://new.example.com/assets/entry-1.js"
      assert_not_includes html, "old.example.com"
      assert_empty leftovers(root)
    end
  end

  it "does not touch what is there, or leave anything behind, when it fails partway" do
    with_root do |root|
      prepare(root, host: "assets.example.com")
      before = File.read(File.join(shell_dir(root), "index.html"))
      write_build(File.join(root, "build"), entry: "entry-2.js")

      _out, _err, status = prepare(root, host: "not a host")

      assert_not status.success?
      assert_equal before, File.read(File.join(shell_dir(root), "index.html"))
      assert_equal %w[entry-1.js shared.js], Dir.children(assets_dir(root)).sort
      assert_empty leftovers(root)
    end
  end

  it "does not touch what is there when there is no build" do
    with_root do |root|
      prepare(root)
      FileUtils.rm_rf(File.join(root, "build"))

      _out, err, status = prepare(root)

      assert_not status.success?
      assert_includes err, "no #{File.join(root, "build")}/index.html"
      assert_includes File.read(File.join(shell_dir(root), "index.html")), "/assets/entry-1.js"
      assert_empty leftovers(root)
    end
  end
end
