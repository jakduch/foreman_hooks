require 'test_helper'

class RenderHookTest < ActiveSupport::TestCase
  test "uses an underscored model name for RABL templates" do
    model = Class.new { include ForemanHooks::Util }
    model.stubs(:name).returns('ConfigReport')
    hook = model.new

    assert_equal 'config_report', hook.render_hook_type
    assert_equal 'api/v2/config_reports/show', hook.rabl_path
  end
end
