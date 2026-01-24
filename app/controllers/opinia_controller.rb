class OpiniaController < ApplicationController
  before_action :set_opinium, only: %i[ show edit update destroy ]

  # GET /opinia or /opinia.json
  def index
    @opinia = Opinium.all
  end

  # GET /opinia/1 or /opinia/1.json
  def show
  end

  # GET /opinia/new
  def new
    @opinium = Opinium.new
  end

  # GET /opinia/1/edit
  def edit
  end

  # POST /opinia or /opinia.json
  def create
    @opinium = Opinium.new(opinium_params)

    if @opinium.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to pracownik_path(@opinium.pracownik_id), notice: "Opinia dodana." }
      end
    else
      redirect_to pracownik_path(params[:opinium][:pracownik_id]), alert: "Błąd"
    end
  end



  # PATCH/PUT /opinia/1 or /opinia/1.json
  def update
    if @opinium.update(opinium_params)
      redirect_to @opinium
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /opinia/1 or /opinia/1.json
  def destroy
    @opinium.destroy!

    redirect_to opinia_path
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_opinium
      @opinium = Opinium.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def opinium_params
      params.expect(opinium: [ :pracownik_id, :ocena, :komentarz ])
    end
end
