module Admin
  class ProjectsController < BaseController
    before_action :set_project, only: [ :edit, :update, :destroy ]

    def index
      @projects = Project.ordered
    end

    def new
      @project = Project.new
    end

    def edit
      # @project set by before_action
    end

    def create
      @project = Project.new(project_params)
      if @project.save
        redirect_to admin_projects_path, notice: "Project created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def update
      if @project.update(project_params)
        redirect_to admin_projects_path, notice: "Project updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @project.destroy
      redirect_to admin_projects_path, notice: "Project deleted."
    end

    private

    def set_project    = @project = Project.find(params[:id])
    def project_params = params.require(:project).permit(:title, :url, :github_url, :featured, :position, :description)
  end
end
