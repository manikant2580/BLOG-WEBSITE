class HomesController < ApplicationController
  def index
    @blogs = Blog.all.order(created_at: :desc) # newest first
  end

  def about
  end

  def service
  end

  def contact
  end
end
