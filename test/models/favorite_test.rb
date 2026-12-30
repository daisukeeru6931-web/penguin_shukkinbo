require "test_helper"

class FavoriteTest < ActiveSupport::TestCase
  test "いいねは、1つの記録に1人1回だけ" do
    favorite = Favorite.new(user: users(:suzuki), post: posts(:sato_post))
    assert_not favorite.valid?
  end
end
