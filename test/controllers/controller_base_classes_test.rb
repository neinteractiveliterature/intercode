# frozen_string_literal: true
require "test_helper"

class ControllerBaseClassesTest < ActiveSupport::TestCase
  CONTROLLERS = [ApplicationController, WebController].freeze
  SHARED_METHODS =
    %i[public_instance_methods protected_instance_methods private_instance_methods].flat_map do |list|
      IntercodeControllerBehavior.public_send(list, false)
    end

  it "gives Devise's and Doorkeeper's controllers the web parent" do
    assert_operator Devise::SessionsController, :<, WebController
    assert_operator Doorkeeper::AuthorizationsController, :<, WebController
  end

  # A module included after the shared behavior could silently replace one of its methods, as Pundit's pundit_user would
  CONTROLLERS.each do |controller|
    it "uses the shared behavior's own methods in #{controller.name}" do
      overridden =
        SHARED_METHODS.reject { |name| controller.instance_method(name).owner == IntercodeControllerBehavior }

      assert_empty overridden
    end
  end
end
