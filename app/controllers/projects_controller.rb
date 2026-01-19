class ProjectsController < ApplicationController
    def index 
        @projects = Project.all
    end
    def show
        @project = Project.find(params[:id])
    end
    def new 
        @project = Project.new
    end 
      def edit 
        @project = Project.find(params[:id])
    end
    def create 
        @project = Project.new(project_params)
        if @project.save
            flash[ :noticee] = "Projet crée"
            redirect_to project_path(@project)
        else 
            render :new, status: :unprocessable_entity
        end
    end
    def update 
        @project = Project.find(params[:id])
        if @project.update(project_params)
            flash[ :notice] = "Projet modifié"
            redirect_to project_path(@project)
        else 
            render :edit, status: :unprocessable_entity
        end
    end
    def destroy
        @project = Project.find(params[:id])
        @project.destroy
        flash[ :notice] = "Projet supprimé"
        redirect_to projects_path
    end
    def project_params
        params.require(:project).permit(:name)
    end
end
  