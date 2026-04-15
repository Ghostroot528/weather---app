class WeatherController < ApplicationController
  def index

    api_key = "9138da21413860af841299bd3cc4d836"
    city = params[:city] || "Chennai"

    url = "https://api.openweathermap.org/data/2.5/weather?q=#{city}&appid=#{api_key}&units=metric"

    @data = HTTParty.get(url)
  end
end