class CryptoPriceService
  include HTTParty
  base_uri 'https://api.coingecko.com/api/v3'

  def self.fetch_price(symbol)
    response = get("/simple/price", query: {
      ids: symbol,
      vs_currencies: 'usd',
      x_cg_demo_api_key: ENV['COINGECKO_API_KEY']
    })

    if response.success?
      response[symbol]["usd"]
    else
      nil
    end
  rescue StandardError
    nil
  end
end