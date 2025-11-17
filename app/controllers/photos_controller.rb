class PhotosController < ApplicationController
  def index
    @photos = Photo.all

    render template: "photos/index"
  end

  def show
    @photo = Photo.find(params[:id])

    render template: "photos/show"
  end

  # def new
  #   @photo = Photo.new
  # end

  def create
    @photo = Photo.new(
      name: params[:name],
      width: params[:width],
      height: params[:height]
    )

    render template: "photos/show"

    if @photo.save
      render :show, status: :created
    else
      render json: { errors: @photo.errors }, status: :unprocessable_entity
    end
  end


  def update
    @photo = Photo.find(params[:id])

    @photo.update(
      name: params[:name] || @photo.name,
      width: params[:width] || @photo.width,
      height: params[:height] || @photo.height
    )
    render :show
      
  end

  def destroy
    @photo = Photo.find(params[:id])

    @photo.destroy
    
    render json: {message: "Photo deleted..."}
  end

  # private
  # def set_photo
  #   @photo = Photo.find(params[:id])
  # end

  # def photo_params
  #   params.expect(photo: [ :name])
  # end

end
