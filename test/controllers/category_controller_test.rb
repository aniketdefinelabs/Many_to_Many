require "test_helper"

class CategoryControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get category_new_url
    assert_response :success
  end

  test "should get showById" do
    get category_showById_url
    assert_response :success
  end

  test "should get showAll" do
    get category_showAll_url
    assert_response :success
  end

  test "should get delete" do
    get category_delete_url
    assert_response :success
  end
end
