class NewsController < ApplicationController
  def create
    New.create(
      body: params[:new][:body]
      user_id: params[:new][:user_id]
    )
  end

  def delete
    @new = New.find(params[:id])
    @new.destroy
  end

  def update
    @new = New.find(params[:id])
    @new.update(
      body: params[:new][:body]
      user_id: params[:new][:user_id]
    )
  end

  def index
    @news = New.all
  end

  def show
    @new = New.find(params[:id])

  def new
    
  end
end
