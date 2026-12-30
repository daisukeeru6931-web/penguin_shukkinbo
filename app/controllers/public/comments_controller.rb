class Public::CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :reject_non_member

  # コメントを送る
  def create
    @post = Post.find(params[:post_id])
    @comment = Comment.new(comment_params)
    @comment.user = current_user
    @comment.post_id = @post.id
    if @comment.save
      replace_comments(Comment.new, :ok)
    else
      replace_comments(@comment, :unprocessable_content)
    end
  end

  # コメントを消す（自分のコメントだけ）
  def destroy
    @post = Post.find(params[:post_id])
    current_user.comments.where(post: @post, id: params[:id]).destroy_all
    replace_comments(Comment.new, :ok)
  end

  private

  # 画面を切り替えずに、コメントの部分だけを入れ替える
  def replace_comments(comment, status)
    render turbo_stream: turbo_stream.replace("comments", partial: "public/comments/comments", locals: { post: @post, comment: comment }), status: status
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
