class CategoryController < ApplicationController
  def new
  end

  def create
    @category = Category.new(params.require(:category).permit(:name))
    @category.save
    redirect_to "/user/home", notice: "Article created successfully"
  end
  def showById
    @category = Category.find(params[:id])
  end

  def showAll
    @categories=Category.all
  end

  def edit
    @category = Category.find(params[:id])
  end

  def update
    @category = Category.find(params[:id])
    @category.update(params.require(:category).permit(:name, article_ids: []))
    redirect_to "/user/UserProfile"
  end

  def deleteCategoryfromcategory
    @category=Category.find(params[:id])
    @category.destroy
    redirect_to "/user/UserProfile"
  end

  def deleteArticlefromCategory
    @article =Article.find(params[:id])
    @article.destroy
    redirect_to "/user/UserProfile"
  end
end
