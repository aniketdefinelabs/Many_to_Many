Rails.application.routes.draw do
root "user#home"


  get "user/signin"
  post "/user/addUser"
  post "/user/loginUser"
  get "user/edit"
  get "user/delete"
  get "user/login"
  get "user/logout"
  get "user/home"
  get "user/UserProfile"
  get "user/search"



  get "category/new"
  get "category/showAll"
  get "category/delete"
get "category/showById/:id", to: "category#showById", as: :category
get "category/edit/:id", to: "category#edit"
patch "category/update/:id", to: "category#update"
delete "deleteCategoryfromCategory/:id" => "category#deleteCategoryfromCategory"
delete "deleteArticlefromCategory/:id" => "category#deleteArticlefromCategory"
post "category/create"




  get "article/new/:id" => "article#new"
  get "article/showById/:id", to: "article#showById", as: :article_showById
  get "article/showAll"
  get "article/delete"
  post "article/create/:id"=>"article#create"
  get "article/edit/:id", to: "article#edit"
  patch "article/update/:id", to: "article#update"
  delete "deleteArticlefromArticle/:id" => "article#deleteArticlefromArticle"
  delete "deleteCategoryfromArticle/:id" => "article#deleteCategoryfromArticle"
end
