# 管理者（新規登録の画面は作らず、最初からデータに登録しておく）
class Admin < ApplicationRecord
  devise :database_authenticatable, :validatable
end
