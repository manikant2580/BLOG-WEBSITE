class LikesController < ApplicationController
  before_action :require_login
  before_action :set_blog

  def create
    @blog.likes.create(user: current_user)
    redirect_to blogs_path
  end

  def destroy
    like = @blog.likes.find_by(user: current_user)
    like.destroy if like
    redirect_to blogs_path
  end

  private

  def set_blog
    @blog = Blog.find(params[:blog_id])
  end
end

