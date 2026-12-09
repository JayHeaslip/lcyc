require "test_helper"

class RightTest < ActiveSupport::TestCase
  test "synchronize_with_controllers removes rights for nonexistent controllers" do
    stale_right = Right.create!(
      name: "NonExistentController.index",
      controller: "non_existent",
      action: "index"
    )

    assert_difference("Right.count", -1) do
      Right.synchronize_with_controllers
    end

    assert_nil Right.find_by(id: stale_right.id)
  end
end
