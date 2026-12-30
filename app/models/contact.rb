# お問い合わせ（表には保存しない。入力の確認と、メールに使うだけ）
class Contact
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :email, :string
  attribute :body, :string

  validates :name, presence: true, length: { maximum: 20 }
  validates :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :body, presence: true, length: { maximum: 500 }
end
