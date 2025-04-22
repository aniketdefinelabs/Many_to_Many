require "test_helper"

class ArticleControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get article_new_url
    assert_response :success
  end

  test "should get showById" do
    get article_showById_url
    assert_response :success
  end

  test "should get showAll" do
    get article_showAll_url
    assert_response :success
  end

  test "should get delete" do
    get article_delete_url
    assert_response :success
  end
end
