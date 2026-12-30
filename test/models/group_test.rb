require "test_helper"

class GroupTest < ActiveSupport::TestCase
  test "会を作った人は、自動でメンバーになる" do
    group = Group.create!(name: "新しい会", user: users(:suzuki))
    assert_equal "approved", group.status_of(users(:suzuki))
  end
end
