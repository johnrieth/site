class ProjectsController < ApplicationController
  def index
    @projects = Project.ordered
  end
end
