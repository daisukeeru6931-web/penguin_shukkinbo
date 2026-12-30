class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # 検索の言葉の前後に % を付ける（言葉の中の % や _ は、ただの文字として探す）
  def self.like_word(word)
    "%#{sanitize_sql_like(word, "!")}%"
  end
end
