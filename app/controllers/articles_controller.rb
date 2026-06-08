class ArticlesController < ApplicationController
  allow_unauthenticated_access only: [:index, :show]

  before_action :set_article, only: [:show, :edit, :update, :destroy, :report]
  before_action :authorize_owner, only: [:edit, :update, :destroy]

  def index
    @articles = Article.where(archived: false)
  end

  def show
  end

  def new
    @article = Article.new
  end

  def create
    @article = Current.user.articles.build(article_params)

    if @article.save
      redirect_to @article
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @article.update(article_params)
      redirect_to @article
    else
      render :edit
    end
  end

  def destroy
    @article.destroy
    redirect_to articles_path
  end

  def report
    @article.increment!(:reports_count)

    redirect_to articles_path
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def authorize_owner
    redirect_to articles_path unless @article.user == Current.user
  end

  def article_params
    params.expect(article: [:title, :body, :image])
  end
end