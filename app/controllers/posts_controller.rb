class PostsController < ApplicationController
  def index
    @posts = Post.paginate(page: params[:page], per_page: 12)
    @posts.eager_load(:akiyama)
  end
end
