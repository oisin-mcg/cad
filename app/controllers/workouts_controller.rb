class WorkoutsController < ApplicationController
  before_action :set_workout, only: %i[show edit update destroy]

  # GET /workouts
  def index
    @q        = params[:q].to_s.strip
    @from     = params[:from]
    @to       = params[:to]
    @min_cals = params[:min_cals]

    scope = Workout.search(@q)
                   .from_date(@from)
                   .to_date(@to)
                   .min_cals(@min_cals)
                   .order(date: :desc, id: :desc)

    @page     = params.fetch(:page, 1).to_i.clamp(1, 1_000_000)
    @per_page = 20
    @total    = scope.count
    @workouts = scope.offset((@page - 1) * @per_page).limit(@per_page)
  end

  # GET /workouts/1
  def show; end

  # GET /workouts/new
  def new
    @workout = Workout.new
  end

  # GET /workouts/1/edit
  def edit; end

  # POST /workouts
  def create
    @workout = Workout.new(workout_params)

    respond_to do |format|
      if @workout.save
        format.html { redirect_to @workout, notice: "Workout was successfully created." }
        format.json { render :show, status: :created, location: @workout }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @workout.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /workouts/1
  def update
    respond_to do |format|
      if @workout.update(workout_params)
        format.html { redirect_to @workout, notice: "Workout was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @workout }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @workout.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /workouts/1
  def destroy
    @workout.destroy!
    respond_to do |format|
      format.html { redirect_to workouts_path, notice: "Workout was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_workout
    @workout = Workout.find(params[:id])
  end

  def workout_params
    params.require(:workout).permit(:name, :duration, :calories, :date)
  end
end
