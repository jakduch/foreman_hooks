require 'test_helper'

class UtilTest < ActiveSupport::TestCase
  class Hook
    include ForemanHooks::Util

    def logger
      Rails.logger
    end
  end

  test "executes a hook without a current user" do
    previous_user = ENV['FOREMAN_HOOKS_USER']
    User.stubs(:current).returns(nil)

    success, = Hook.new.exec_hook_int('', '/bin/sh', '-c', 'test -z "$FOREMAN_HOOKS_USER"')

    assert success
  ensure
    ENV['FOREMAN_HOOKS_USER'] = previous_user
  end
end
