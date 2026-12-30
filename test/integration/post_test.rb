require "test_helper"

class PostFlowTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup { sign_in users(:sato) }

  test "記録を投稿すると、詳細に進む" do
    assert_difference("Post.count", 1) do
      post posts_path, params: { post: { aquarium_id: aquariums(:aichi).id, species_id: species(:adelie).id, met_on: "2026-12-02" } }
    end
    assert_redirected_to post_path(Post.last)
  end

  test "入力が足りないと、投稿できない" do
    assert_no_difference("Post.count") { post posts_path, params: { post: { body: "見本" } } }
    assert_response :unprocessable_content
  end

  test "種類で検索すると、記録と会える水族館が出る" do
    get searches_path, params: { range: "post", word: "コウテイ" }
    assert_select ".post-card", 1
    assert_select ".search-aquarium", text: "愛知県こおりの港水族館"
  end

  test "地図で種類と都道府県を選ぶと、両方に合う水族館だけが出る" do
    get maps_path, params: { species_id: species(:emperor).id, prefecture: "愛知県" }
    assert_select ".map-card", 1
    get maps_path, params: { species_id: species(:emperor).id, prefecture: "香川県" }
    assert_select ".map-card", 0
  end

  test "いいねを押すと1つ増え、取り消すと1つ減る" do
    assert_difference("Favorite.count", 1) { post post_favorites_path(posts(:sato_post)), as: :turbo_stream }
    assert_difference("Favorite.count", -1) { delete post_favorites_path(posts(:sato_post)), as: :turbo_stream }
  end

  test "退会すると、ログインできなくなる" do
    patch withdraw_users_path
    assert_redirected_to new_user_registration_path
    post user_session_path, params: { user: { email: "sato@example.com", password: "password" } }
    get favorites_path
    assert_redirected_to new_user_session_path
  end
end
