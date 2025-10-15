class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :correct_user
  def show
    @user = User.find(params[:id])
    @akiyamas = @user.akiyamas
    @liked_posts = @user.liked_posts
  end

  private
    def correct_user
      @user = User.find(params[:id])
      redirect_to(posts_path) unless @user == current_user
    end
end
