if @movie.persisted?
  json.form render(partial: "movies/form", formats: :html, locals: {movie: movie.new})
  json.inserted_item render(partial: "movies/movie", formats: :html, locals: {movie: @movie})
else
  json.form render(partial: "movies/form", formats: :html, locals: {movie: @movie})
end
