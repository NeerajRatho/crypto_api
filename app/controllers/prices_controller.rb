class PricesController < ApplicationController
    def show
        symbol = params[:symbol]
        if symbol.blank?
            render json: {error: "Symbole is require"}, status: :bad_request
        end
        price = Rails.cache.read("price_#{symbol}")

        if price.nil?
           cryptoPrice = CryptoPrice.find_by(symbol: symbol)
           price = cryptoPrice&.price
        end

        if price
            render json: { symbol: symbol, price: price}
        else
            render json: {error: "Price not available"}, status: :not_found
        end
    end
end
