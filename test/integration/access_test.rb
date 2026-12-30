require "test_helper"

class AccessTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "ログインなしで見られる画面" do
    [root_path, about_path, maps_path, map_path(aquariums(:aichi)), aquarium_path(aquariums(:aichi)),
      posts_path, post_path(posts(:sato_post)), user_path(users(:sato))].each do |path|
      get path
      assert_response :success, path
    end
  end

  test "ログインなしで投稿や検索を開くと、ログイン画面に進む" do
    [new_post_path, searches_path, groups_path, favorites_path].each do |path|
      get path
      assert_redirected_to new_user_session_path, path
    end
  end

  test "ゲストは、見ることだけできて、投稿はできない" do
    sign_in users(:guest)
    get groups_path
    assert_response :success
    assert_no_difference("Post.count") { post posts_path, params: { post: { body: "見本" } } }
    assert_redirected_to root_path
  end

  test "他の人の記録は、編集も削除もできない" do
    sign_in users(:suzuki)
    patch post_path(posts(:sato_post)), params: { post: { body: "書きかえ" } }
    assert_equal "プールで泳いでいました", posts(:sato_post).reload.body
    assert_no_difference("Post.count") { delete post_path(posts(:sato_post)) }
  end

  test "会員は、管理者の画面を開けない" do
    sign_in users(:sato)
    get admin_users_path
    assert_redirected_to new_admin_session_path
  end

  test "管理者は、管理者の画面を全部開ける" do
    sign_in admins(:admin), scope: :admin
    [admin_root_path, admin_comments_path, admin_groups_path, admin_species_index_path,
      admin_aquariums_path, admin_posts_path].each do |path|
      get path
      assert_response :success, path
    end
  end
end
