require "test_helper"

class AkiyamasControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get akiyamas_new_url
    assert_response :success
  end

  test "should get create" do
    get akiyamas_create_url
    assert_response :success
  end
end
