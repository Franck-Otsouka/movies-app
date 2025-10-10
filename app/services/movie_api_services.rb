
require 'uri'
require 'net/http'

class MovieApiService
  BASE_URL = "YOUR_API_BASE_URL".freeze

  def initialize
    @api_key = Rails.application.credentials.movie_db.api_key
  end

  def search_movies(query)
    url = URI("#{BASE_URL}/search/movie?api_key=#{@api_key}&query=#{URI.encode_www_form_component(query)}")
    response = Net::HTTP.get(url)
    JSON.parse(response)
  end
end
