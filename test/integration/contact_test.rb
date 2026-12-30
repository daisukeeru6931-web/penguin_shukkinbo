require "test_helper"

class ContactTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper

  test "ログインなしで送ると、管理者にメールが届く" do
    get new_contact_path
    assert_response :success

    assert_emails 1 do
      post contacts_path, params: { contact: { name: "佐藤", email: "sato@example.com", body: "住所が間違っています" } }
    end
    assert_redirected_to about_path

    mail = ActionMailer::Base.deliveries.last
    assert_equal [admins(:admin).email], mail.to
    assert_equal ["sato@example.com"], mail.reply_to
    assert_includes mail.body.decoded.force_encoding("UTF-8"), "住所が間違っています"
  end

  test "入力が足りないと、送れない" do
    assert_no_emails do
      post contacts_path, params: { contact: { name: "", email: "", body: "" } }
    end
    assert_response :unprocessable_content
  end

  test "メールアドレスの形が違うときと、文字数が多いときは、送れない" do
    assert_no_emails do
      post contacts_path, params: { contact: { name: "佐藤", email: "sato", body: "あ" } }
      post contacts_path, params: { contact: { name: "佐藤", email: "sato@example.com", body: "あ" * 501 } }
    end
  end
end
