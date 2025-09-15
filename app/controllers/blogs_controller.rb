class BlogsController < ApplicationController
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy, :my_blogs, :like, :unlike]
  before_action :set_blog, only: [:show, :edit, :update, :destroy, :like, :unlike]
  before_action :authorize_user, only: [:edit, :update, :destroy]

  def index
    @blogs = Blog.all.order(created_at: :desc)
  end

  def my_blogs
    @blogs = current_user.blogs.order(created_at: :desc)
  end

  def show; end

  def new
    @blog = current_user.blogs.build
  end

  def create
    @blog = current_user.blogs.build(blog_params)
    if @blog.save
      redirect_to @blog, notice: "Blog created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @blog.update(blog_params)
      redirect_to @blog, notice: "Blog updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @blog.destroy
    redirect_to my_blogs_path, notice: "Blog deleted successfully."
  end

  # 👍 Like a blog
  def like
    unless @blog.liked_by?(current_user)
      @blog.likes.create(user: current_user)
    end
    redirect_back fallback_location: blogs_path, notice: "You liked this blog."
  end

  # 👎 Unlike a blog
 def unlike
    like = @blog.likes.find_by(user: current_user)
    like.destroy if like
    redirect_back fallback_location: blogs_path
  end

  private

  def set_blog
    @blog = Blog.find(params[:id])
  end

  def blog_params
    params.require(:blog).permit(:title, :description, :image)
  end

  def require_login
    redirect_to login_path, alert: "Please log in first." unless logged_in?
  end

  def authorize_user
    redirect_to blogs_path, alert: "Not authorized!" unless @blog.user == current_user
  end
end
