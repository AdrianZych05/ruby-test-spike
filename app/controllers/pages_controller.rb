class PagesController < ApplicationController
  def home
    @message = params[:message]
  end

  def page1
    @message = params[:message]
    @allMessages = AllMessages.all
  end

  def update
    puts '--------------------------------------' + request.path
    @message = params[:input]
    if @message
      AllMessages.create(message: @message)
    end

    @redirect = params[:redirect]
    redirect_to send(@redirect, message: @message)
  end
end
