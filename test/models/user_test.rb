require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "名前は必須で、20文字まで" do
    user = users(:sato)
    user.name = ""
    assert_not user.valid?
    user.name = "あ" * 21
    assert_not user.valid?
  end

  test "ゲストは、何回呼んでも1人だけ" do
    assert_no_difference("User.count") { 2.times { User.guest } }
    assert User.guest.guest?
  end

  test "会員の検索に、ゲストと退会した会員は出ない" do
    users(:suzuki).withdraw
    assert_includes User.search_for("佐藤"), users(:sato)
    assert_empty User.search_for("ゲスト")
    assert_empty User.search_for("鈴木")
  end

  test "退会すると、記録と会は消え、会員は退会の状態で残る" do
    user = users(:sato)
    user.withdraw
    assert_not user.reload.is_active
    assert_empty user.posts
    assert_empty user.groups
    assert_not user.active_for_authentication?
  end
end
