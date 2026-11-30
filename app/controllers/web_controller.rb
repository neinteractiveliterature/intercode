# frozen_string_literal: true
# The parent of Devise's and Doorkeeper's controllers (see their initializers), which need the whole of
# ActionController::Base.
class WebController < ActionController::Base # rubocop:disable Rails/ApplicationController
  include IntercodeControllerBehavior
end
