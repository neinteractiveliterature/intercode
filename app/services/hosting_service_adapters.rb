# frozen_string_literal: true
module HostingServiceAdapters
  ADAPTER_CLASSES = [HostingServiceAdapters::Fly, HostingServiceAdapters::Ecs].freeze

  def self.find_adapter
    ADAPTER_CLASSES.map(&:new).find(&:applicable?)
  end
end
