module Admin
  class PostsController < BaseController
    before_action :set_post, only: [ :edit, :update, :destroy ]

    def index
      @posts = Post.order(created_at: :desc)
    end

    def new
      @post = Post.new
    end

    def edit
      # @post set by before_action
    end

    def create
      @post = Post.new(post_params)
      if @post.save
        redirect_to admin_posts_path, notice: "Post published."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def update
      if @post.update(post_params)
        redirect_to admin_posts_path, notice: "Post updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @post.destroy
      redirect_to admin_posts_path, notice: "Post deleted."
    end

    private

    def set_post    = @post = Post.find(params[:id])
    def post_params = params.require(:post).permit(:title, :slug, :published_at, :body)
  end
end
