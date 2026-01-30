require "test_helper"

class FeatureFlagsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get feature_flags_index_url
    assert_response :success
  end

  test "should get new" do
    get feature_flags_new_url
    assert_response :success
  end

  test "should get create" do
    get feature_flags_create_url
    assert_response :success
  end

  test "should get edit" do
    get feature_flags_edit_url
    assert_response :success
  end

  test "should get update" do
    get feature_flags_update_url
    assert_response :success
  end

  test "should get show" do
    get feature_flags_show_url
    assert_response :success
  end
end
