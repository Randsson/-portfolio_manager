class ExperiencesController < ApplicationController
  before_action :set_experience, only: [:edit, :update, :destroy]
  before_action :require_user
  before_action :require_same_user, only: [:edit, :update, :destroy]

  def index
    @experiences = current_user.experiences.by_date
  end

  def new
    @experience = current_user.experiences.build
  end

  def create
    @experience = current_user.experiences.build(experience_params)
    
    if @experience.save
      flash[:success] = "Experiência adicionada com sucesso!"
      redirect_to experiences_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @experience.update(experience_params)
      flash[:success] = "Experiência atualizada com sucesso!"
      redirect_to experiences_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @experience.destroy
    flash[:success] = "Experiência removida com sucesso!"
    redirect_to experiences_path
  end

  private

  def set_experience
    @experience = current_user.experiences.find(params[:id])
  end

  def experience_params
    params.require(:experience).permit(:company, :position, :start_date, :end_date, :description, :current)
  end

  def require_same_user
    if current_user != @experience.user
      flash[:danger] = "Você só pode editar suas próprias experiências"
      redirect_to experiences_path
    end
  end
end
