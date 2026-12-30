require "test_helper"

class ConfirmationTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper
  include Devise::Test::IntegrationHelpers

  test "登録するとメールが届き、リンクを押すまでは投稿できない" do
    assert_emails(1) { sign_up }
    user = User.find_by!(email: "sato2@example.com")
    assert_redirected_to user_path(user)
    assert_equal ["sato2@example.com"], ActionMailer::Base.deliveries.last.to

    get new_post_path
    assert_redirected_to user_path(user)
    assert_no_difference("GroupUser.count") { post group_group_users_path(groups(:penta)) }
    get edit_user_information_path
    assert_response :success

    get link_in_mail
    assert_redirected_to user_path(user)
    assert user.reload.confirmed?
    get new_post_path
    assert_response :success
  end

  test "3日を過ぎたリンクは使えず、もう一度送ると新しいリンクが届く" do
    sign_up
    user = User.find_by!(email: "sato2@example.com")
    old_link = link_in_mail

    travel 4.days do
      get old_link
      assert_not user.reload.confirmed?
      assert_emails(1) { post user_confirmation_path }
      assert_not_equal old_link, link_in_mail
      get link_in_mail
      assert user.reload.confirmed?
    end
  end

  test "メールアドレスを変えると、リンクを押したあとに変わる" do
    user = users(:sato)
    sign_in user
    assert_emails 1 do
      patch user_information_path, params: { user: { email: "new@example.com" } }
    end
    assert_equal ["new@example.com"], ActionMailer::Base.deliveries.last.to
    assert_equal "sato@example.com", user.reload.email

    get user_path(user)
    assert_includes response.body, "new@example.com"
    get link_in_mail
    assert_equal "new@example.com", user.reload.email
  end

  test "ゲストは、確認のメールを送れない" do
    sign_in users(:guest)
    assert_no_emails { post user_confirmation_path }
    assert_redirected_to root_path
  end

  private

  def sign_up
    post user_registration_path, params: { user: {
      name: "佐藤", email: "sato2@example.com", password: "password", password_confirmation: "password"
    } }
  end

  # 最後に届いたメールの中のリンク（サイト名より後ろの部分）
  def link_in_mail
    ActionMailer::Base.deliveries.last.body.decoded[%r{/users/confirmation[^"]+}]
  end
end
