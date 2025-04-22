class ArticleController < ApplicationController
  def new
  end
  def create
    @user = User.find(params[:id])

    @article = Article.new(params.require(:article).permit(:title, :description, category_ids: []))
    @article.user_id=@user.id
    if @article.save
      redirect_to "/user/home", notice: "Article created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end


  def showById
    @article=Article.find(params[:id])
  end

  def showAll
    @user = User.find(session[:user_id])

    @articles=@user.articles
  end

  def edit
    @article = Article.find(params[:id])
  end

  def update
    @article = Article.find(params[:id])
    @article.update(params.require(:article).permit(:title, :description, category_ids: []))
    redirect_to "/user/UserProfile"
  end

  def deleteArticlefromArticle
    @article = Article.find(params[:id])
    @article.destroy
    redirect_to "/user/UserProfile"
  end
  def deleteCategoryfromArticle
    @category=Category.find(params[:id])
    @category.destroy
    redirect_to "/user/UserProfile"
  end
end
