class UserController < ApplicationController
  def signin
  end

  def addUser
    @user=User.new(params.require(:user).permit(:name, :email, :password))
    @user.save
    redirect_to "/user/login"
  end
  def edit
  end

  def delete
  end

  def login
  end


  def loginUser
    @user = User.find_by(email: params[:user][:email])

    if @user.password === params[:password]
      session[:user_id] = @user.id

      redirect_to "/user/home"
    else
      flash[:alert] = "Invalid email or password"
      redirect_to "/user/signin"
    end
  end

  def logout
    session[:user_id]=nil
    redirect_to "/user/login"
  end

  def UserProfile
    @user = User.find(session[:user_id])
    @articles=@user.articles
  end

  def search
    if params[:query].present?
      keyword = "%#{params[:query].downcase}%"
      @articles = Article.where("LOWER(title) LIKE ? OR LOWER(description) LIKE ?", keyword, keyword)
      @user = User.find(session[:user_id]) if session[:user_id]
      flash.now[:notice] = "Showing results for: #{params[:query]}"
      render :home
    else
      redirect_to "/user/home", alert: "Please enter a search term."
    end
  end


  def home
    @articles=Article.all
  end
end
