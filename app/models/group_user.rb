# 会への参加（0：申請中、1：承認）
class GroupUser < ApplicationRecord
  belongs_to :user
  belongs_to :group

  enum :status, { applying: 0, approved: 1 }

  # 同じ会に、重ねて申請できない
  validates :user_id, uniqueness: { scope: :group_id }
end
