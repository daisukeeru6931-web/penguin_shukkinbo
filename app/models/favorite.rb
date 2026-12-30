class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :post

  # いいねは、1つの記録に1人1回だけ
  validates :user_id, uniqueness: { scope: :post_id }
end
