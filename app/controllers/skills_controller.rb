class SkillsController < ApplicationController
  before_action :set_skill, only: [:edit, :update, :destroy]
  before_action :require_user
  before_action :require_same_user, only: [:edit, :update, :destroy]

  def index
    @skills = current_user.skills.by_level
  end

  def new
    @skill = current_user.skills.build
  end

  def create
    @skill = current_user.skills.build(skill_params)
    
    if @skill.save
      flash[:success] = "Habilidade adicionada com sucesso!"
      redirect_to skills_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @skill.update(skill_params)
      flash[:success] = "Habilidade atualizada com sucesso!"
      redirect_to skills_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @skill.destroy
    flash[:success] = "Habilidade removida com sucesso!"
    redirect_to skills_path
  end

  private

  def set_skill
    @skill = current_user.skills.find(params[:id])
  end

  def skill_params
    params.require(:skill).permit(:name, :level)
  end

  def require_same_user
    if current_user != @skill.user
      flash[:danger] = "Você só pode editar suas próprias habilidades"
      redirect_to skills_path
    end
  end
end
