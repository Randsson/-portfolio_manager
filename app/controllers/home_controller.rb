class HomeController < ApplicationController
  def index
    @projects = Project.includes(:user).recent.limit(6)
    @users = User.limit(4)
  end
end
