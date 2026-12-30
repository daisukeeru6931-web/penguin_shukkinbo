class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com"
  layout "mailer"

  # 開発環境では、ターミナルの記録で日本語を読めるようにする
  after_action { message.transport_encoding = "8bit" if Rails.env.development? }
end
