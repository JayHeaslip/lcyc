require "test_helper"

class UnsubscribeControllerTest < ActionDispatch::IntegrationTest
  test "update sets alert flash when email hash is not found" do
    put "/unsubscribe/nonexistent_email_hash"
    assert_redirected_to root_path
    assert_equal "Email address not found.", flash[:alert]
  end
end
