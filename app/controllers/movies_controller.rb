class MoviesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_movie, only: %i[show]

  # GET /movies
  def index
    # Fetch movies using Pundit scope (returns only movies the user can access)
    @movies = policy_scope(Movie)

    # Optional: search by title
    if params[:query].present?
      @movies = @movies.where("title ILIKE ?", "%#{params[:query]}%")
    end

    # Optional: filter by release year
    if params[:year].present?
      @movies = @movies.where(release_year: params[:year])
    end

    # Optional: filter by director
    if params[:director].present?
      @movies = @user_movies.where("director ILIKE ?", "%#{params[:director]}%")
    end
  end

  # GET /movies/:id
  def show
    authorize @movie
  end

  # GET /movies/new
  # Admin-only actions
  def new
    @movie = current_user.movies.new
    authorize @movie
  end

  # POST /movies
  def create
    @movie = current_user.movies.new(movie_params)
    authorize @movie

    if @movie.save
      redirect_to @movie, notice: "Movie was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /movies/:id/edit
  def edit
    set_movie
    authorize @movie
  end

  # PATCH/PUT /movies/:id
  def update
    set_movie
    authorize @movie
    if @movie.update(movie_params)
      redirect_to @movie, notice: "Movie was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /movies/:id
  def destroy
    set_movie
    authorize @movie
    @movie.destroy
    redirect_to movies_path, notice: "Movie was successfully deleted."
  end

  # Optional: search via external API
  def search
    if params[:query].present?
      api_service = MovieApiService.new
      @search_results = api_service.search_movies(params[:query])
    end
  end

  private

  # Load a movie belonging to the current user (enforced via policy_scope)
  def set_movie
    @movie = policy_scope(Movie).find(params[:id])
  end

  # Strong parameters
  def movie_params
    params.require(:movie).permit(:title, :director, :release_year, :genre)
  end
end
