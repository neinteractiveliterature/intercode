# frozen_string_literal: true
module ApplicationHelper
  DEFAULT_NAVBAR_CLASSES = "navbar-fixed-top navbar-expand-md mb-4 navbar-dark bg-intercode-blue"

  def self.obfuscated_email(address)
    address.gsub(".", " DOT ").gsub("@", " AT ")
  end
end
