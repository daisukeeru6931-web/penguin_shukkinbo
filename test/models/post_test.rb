require "test_helper"

class PostTest < ActiveSupport::TestCase
  setup { @post = posts(:sato_post) }

  test "正しい記録は保存できる" do
    assert @post.valid?
  end

  test "未来の日付は選べない" do
    @post.met_on = Date.tomorrow
    assert_not @post.valid?
  end

  test "ひとことは200文字まで" do
    @post.body = "あ" * 200
    assert @post.valid?
    @post.body = "あ" * 201
    assert_not @post.valid?
  end

  test "選んだ水族館にいない種類は選べない" do
    @post.species = species(:humboldt)
    assert_not @post.valid?
  end

  test "種類が水族館から外れても、ひとことは直せる" do
    exhibits(:aichi_emperor).destroy
    assert @post.reload.update(body: "直しました")
  end

  test "種類、水族館、ひとことの言葉で検索できる" do
    assert_includes Post.search_for("コウテイ"), @post
    assert_includes Post.search_for("こおりの港"), @post
    assert_includes Post.search_for("プール"), @post
    assert_empty Post.search_for("ぞう")
  end

  test "記号の%で検索しても、全部は出ない" do
    assert_empty Post.search_for("%")
  end
end
