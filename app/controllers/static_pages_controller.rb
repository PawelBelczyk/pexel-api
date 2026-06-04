class StaticPagesController < ApplicationController
  def home
    @collection_id = params[:collection_id]
    @photos = []

    return if @collection_id.blank?

    @photos = PexelsClient.new.collection_photos(@collection_id)
  rescue Faraday::Error, JSON::ParserError, KeyError => e
    @error = "Nie udało się pobrać zdjęć: #{e.message}"
  end
end