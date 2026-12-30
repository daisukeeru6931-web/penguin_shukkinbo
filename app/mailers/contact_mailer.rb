class ContactMailer < ApplicationMailer
  # お問い合わせを、管理者に知らせる（返信すると、送った人に届く）
  def received(contact)
    @contact = contact
    mail(to: Admin.pluck(:email), reply_to: contact.email, subject: "お問い合わせが届きました")
  end
end
