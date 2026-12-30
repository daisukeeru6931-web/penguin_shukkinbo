class Post < ApplicationRecord
  include ImageValidatable

  belongs_to :user
  belongs_to :species
  belongs_to :aquarium

  has_many :comments, dependent: :destroy
  has_many :favorites, dependent: :destroy

  has_one_attached :image

  validates :met_on, presence: true
  validates :body, length: { maximum: 200 }
  validates_image :image
  validate :met_on_is_not_future
  validate :species_is_in_aquarium, if: -> { species_id_changed? || aquarium_id_changed? }

  # 投稿した日が新しい順
  scope :newest, -> { order(created_at: :desc, id: :desc) }

  # カードに出すものを、まとめて取り出す
  scope :for_cards, -> { includes(:user, :species, :aquarium, :favorites, :comments).with_attached_image.newest }

  # 種類の名前、水族館の名前、ひとことのどれかに、キーワードが入っている記録
  def self.search_for(word)
    joins(:species, :aquarium)
      .where("species.name LIKE :word ESCAPE '!' OR aquariums.name LIKE :word ESCAPE '!' OR posts.body LIKE :word ESCAPE '!'", word: like_word(word))
  end

  # この会員が、いいねをしているか
  def favorited_by?(user)
    favorites.any? { |favorite| favorite.user_id == user.id }
  end

  private

  # 未来の日付は選べない（日本時間で判断する）
  def met_on_is_not_future
    errors.add(:met_on, "に、未来の日付は選べません") if met_on.present? && met_on > Date.current
  end

  # 種類は、選んだ水族館にいるものだけ
  def species_is_in_aquarium
    return if species.nil? || aquarium.nil?

    errors.add(:species, "は、選んだ水族館にいるものから選んでください") unless aquarium.species.include?(species)
  end
end
