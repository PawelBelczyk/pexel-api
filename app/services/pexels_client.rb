class PexelsClient
  BASE_URL = "https://api.pexels.com"

  def initialize
    @api_key = ENV.fetch("PEXELS_API_KEY")
  end

  def collection_photos(collection_id)
    response = connection.get("/v1/collections/#{collection_id}") do |request|
      request.params["type"] = "photos"
      request.params["per_page"] = 20
    end

    data = JSON.parse(response.body)
    data["media"] || []
  end

  private

  def connection
    Faraday.new(url: BASE_URL) do |faraday|
      faraday.headers["Authorization"] = @api_key
    end
  end
end