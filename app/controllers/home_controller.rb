class HomeController < ApplicationController
  def index
    @recent_posts = Post.published.limit(3)
    @projects     = Project.ordered.limit(4)
  end
end
