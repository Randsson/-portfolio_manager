class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :require_user, only: [:edit, :update, :destroy]
  before_action :require_same_user, only: [:edit, :update, :destroy]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    
    if @user.save
      session[:user_id] = @user.id
      flash[:success] = "Conta criada com sucesso!"
      redirect_to @user
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @projects = @user.projects.recent.limit(6)
    @skills = @user.skills.by_level
    @experiences = @user.experiences.by_date
  end

  def edit
  end

  def update
    if @user.update(user_params)
      flash[:success] = "Perfil atualizado com sucesso!"
      redirect_to @user
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    session[:user_id] = nil
    flash[:success] = "Conta excluída com sucesso!"
    redirect_to root_path
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :bio, :avatar, :password, :password_confirmation)
  end

  def require_same_user
    if current_user != @user
      flash[:danger] = "Você só pode editar seu próprio perfil"
      redirect_to root_path
    end
  end
end
