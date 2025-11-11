class MealsController < ApplicationController
  before_action :set_meal, only: %i[show edit update destroy]

  # GET /meals
  def index
    @q        = params[:q].to_s.strip
    @from     = params[:from]
    @to       = params[:to]
    @min_cals = params[:min_cals]

    scope = Meal.search(@q)
                .from_date(@from)
                .to_date(@to)
                .min_cals(@min_cals)
                .order(date: :desc, id: :desc)

    @page     = params.fetch(:page, 1).to_i.clamp(1, 1_000_000)
    @per_page = 20
    @total    = scope.count
    @meals    = scope.offset((@page - 1) * @per_page).limit(@per_page)
  end

  # GET /meals/1
  def show; end

  # GET /meals/new
  def new
    @meal = Meal.new
  end

  # GET /meals/1/edit
  def edit; end

  # POST /meals
  def create
    @meal = Meal.new(meal_params)

    respond_to do |format|
      if @meal.save
        format.html { redirect_to @meal, notice: "Meal was successfully created." }
        format.json { render :show, status: :created, location: @meal }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @meal.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /meals/1
  def update
    respond_to do |format|
      if @meal.update(meal_params)
        format.html { redirect_to @meal, notice: "Meal was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @meal }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @meal.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /meals/1
  def destroy
    @meal.destroy!
    respond_to do |format|
      format.html { redirect_to meals_path, notice: "Meal was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_meal
    @meal = Meal.find(params[:id])
  end

  def meal_params
    params.require(:meal).permit(:name, :calories, :protein, :carbs, :fat, :date)
  end
end
