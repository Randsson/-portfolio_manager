class ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :edit, :update, :destroy]
  before_action :require_user, except: [:index, :show]
  before_action :require_same_user, only: [:edit, :update, :destroy]

  def index
    @projects = Project.includes(:user).recent
  end

  def show
  end

  def new
    @project = current_user.projects.build
  end

  def create
    @project = current_user.projects.build(project_params)
    
    if @project.save
      flash[:success] = "Projeto criado com sucesso!"
      redirect_to @project
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @project.update(project_params)
      flash[:success] = "Projeto atualizado com sucesso!"
      redirect_to @project
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy
    flash[:success] = "Projeto excluído com sucesso!"
    redirect_to projects_path
  end

  private

  def set_project
    @project = Project.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:title, :description, :technologies, :github_url, :live_url, :image)
  end

  def require_same_user
    if current_user != @project.user
      flash[:danger] = "Você só pode editar seus próprios projetos"
      redirect_to projects_path
    end
  end
end
