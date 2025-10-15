class AkiyamasController < ApplicationController
  before_action :authenticate_user!
  def show
  @akiyama = Akiyama.find(params[:id])
  end
  
  def new
    @akiyama = Akiyama.new
  end

  def create
    require 'open-uri'
    @akiyama = Akiyama.new(akiyama_params)
    @akiyama.user = current_user
    url = Openai.new.generate_image(akiyama_params)
    return if url.blank?

    file_path = OpenURI.open_uri(url)
    @akiyama.image.attach(io: file_path, filename: "sample.jpg")
    if @akiyama.save
      redirect_to akiyama_path(@akiyama), notice: "作成しました"
    else
      render :new, status: :unprocessable_content
    end
  end

  private

    def akiyama_params
      params.require(:akiyama).permit(:name, :job, :age, :gender, :detail)
    end
end
