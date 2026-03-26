class FetchCryptoPriceJob < ApplicationJob
  queue_as :default

  def perform(symbol)
    price = CryptoPriceService.fetch_price(symbol)

    return unless price

    cryptoPrice = CryptoPrice.find_or_initialize_by(symbol: symbol)
    cryptoPrice.update(price: price)

    Rails.cache.write("price_#{symbol}", price, expires_in: 1 .minute)
  end
end
