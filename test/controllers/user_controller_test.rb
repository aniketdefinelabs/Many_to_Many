require "test_helper"

class UserControllerTest < ActionDispatch::IntegrationTest
  test "should get signin" do
    get user_signin_url
    assert_response :success
  end

  test "should get edit" do
    get user_edit_url
    assert_response :success
  end

  test "should get delete" do
    get user_delete_url
    assert_response :success
  end

  test "should get login" do
    get user_login_url
    assert_response :success
  end
end
