require "test_helper"

class FeatureOverridesControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get feature_overrides_create_url
    assert_response :success
  end

  test "should get destroy" do
    get feature_overrides_destroy_url
    assert_response :success
  end
end
