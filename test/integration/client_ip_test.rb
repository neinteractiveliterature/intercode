# frozen_string_literal: true
require "test_helper"

# In production every request reaches Rails from the load balancer, which appends the address that connected to it to
# X-Forwarded-For. For some hostnames that's Cloudflare, which has already appended the visitor's address.
class ClientIpTest < ActionDispatch::IntegrationTest
  LOAD_BALANCER = "10.0.1.20"
  CLOUDFLARE = "172.64.0.10"
  CLOUDFLARE_V6 = "2606:4700::6810:1"
  VISITOR = "203.0.113.7"
  SPOOFED = "198.51.100.99"

  def remote_ip_for(forwarded_for, headers = {})
    get "/healthz", env: { "REMOTE_ADDR" => LOAD_BALANCER }, headers: { "X-Forwarded-For" => forwarded_for, **headers }
    request.remote_ip
  end

  it "uses the visitor's address for requests through Cloudflare" do
    assert_equal VISITOR, remote_ip_for("#{VISITOR}, #{CLOUDFLARE}")
    assert_equal VISITOR, request.ip
  end

  it "uses the visitor's address when Cloudflare connects over IPv6" do
    assert_equal VISITOR, remote_ip_for("#{VISITOR}, #{CLOUDFLARE_V6}")
  end

  it "ignores entries the visitor added ahead of Cloudflare's" do
    assert_equal VISITOR, remote_ip_for("#{SPOOFED}, #{VISITOR}, #{CLOUDFLARE}")
  end

  it "ignores a forged Cloudflare chain from a client that isn't Cloudflare" do
    headers = { "CF-Connecting-IP" => SPOOFED }

    assert_equal VISITOR, remote_ip_for("#{SPOOFED}, #{CLOUDFLARE}, #{VISITOR}", headers)
    assert_equal VISITOR, request.ip
  end

  it "uses the connecting address for requests straight to the load balancer" do
    assert_equal VISITOR, remote_ip_for(VISITOR)
    assert_equal VISITOR, request.ip
  end
end
