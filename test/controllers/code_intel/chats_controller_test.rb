require "test_helper"

module CodeIntel
  class ChatsControllerTest < ActionDispatch::IntegrationTest
    include Engine.routes.url_helpers

    test "should get index" do
      get chats_index_url
      assert_response :success
    end

    test "should get show" do
      get chats_show_url
      assert_response :success
    end

    test "should get new" do
      get chats_new_url
      assert_response :success
    end

    test "should get create" do
      get chats_create_url
      assert_response :success
    end
  end
end
