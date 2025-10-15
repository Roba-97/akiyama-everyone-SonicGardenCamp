class Akiyamas::PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :redirect_if_post_exists, only: [:new, :create]
  def show
    @post = Akiyama.find(params[:akiyama_id]).post
    @comments = @post.comments.all
    @comment = @post.comments.build
  end

  def new
    @akiyama = Akiyama.find(params[:akiyama_id])
    @posts = @akiyama.build_post
  end

  def create
    @post = @akiyama.build_post(post_params)
    if @post.save
      redirect_to [ @post.akiyama, @post ], notice: 'ポストを投稿しました'
    else
      redirect_to new_akiyama_post_url(@akiyama)
    end
  end

  def comment
    @post = Post.find(params[:id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_to [ @post.akiyama, @post ], notice: 'コメントを投稿しました'
    else
      @comments = @post.comments.all
      render :show, status: :unprocessable_content
    end
  end

  def like
    @post = Post.find(params[:id])
    current_user.toggle_like(@post)
    redirect_to [ @post.akiyama, @post ], notice: 'お気に入りに登録しました'
  end

  private
    def post_params
      params.require(:post).permit(:content)
    end

    def comment_params
      params.require(:comment).permit(:content)
    end

    def redirect_if_post_exists
      @akiyama = Akiyama.find(params[:akiyama_id])
      if (post = @akiyama.post)
        redirect_to akiyama_post_path(@akiyama, post), alert: "投稿は既に存在します。"
      end
    end
end
