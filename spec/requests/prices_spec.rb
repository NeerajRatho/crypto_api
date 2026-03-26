require 'rails_helper'

RSpec.describe "Prices", type: :request do
  describe "GET /show" do
    let(:symbol) {'bitcoin'}
    context "DB exist" do
      it "get price from DB" do
        CryptoPrice.create(symbol: symbol, price: 45000)

        get "/prices/#{symbol}"

        body = JSON.parse(response.body)
        expect(response).to have_http_status(:ok)
        expect(body["price"]).to eq(45000)
      end
    end

    context "Not exist" do
      it "price not exist in cache and DB" do
        get "/prices/#{symbol}"

        expect(response).to have_http_status(:not_found)
      end
    end

    context "cache exist" do
      it "get price from cache" do
        Rails.cache.write("price_#{symbol}", 60000)

        get "/prices/#{symbol}"

        body = JSON.parse(response.body)
        expect(body["price"]).to eq(60000)
      end
    end
  end
end
