require 'rails_helper'

RSpec.describe FetchCryptoPriceJob, type: :job do
  let(:symbol) {'bitcoin'}

  # context "Get price by Job" do
  #     it "store price" do
  #       allow(CryptoPriceService).to receive(:fetch_price).with(symbol).and_return(50000)

  #       FetchCryptoPriceJob.perform_now(symbol)

  #       cryptoPrice = CryptoPrice.find_by(symbol: symbol)
  #       except(cryptoPrice).not_to be_nil
  #       except(cryptoPrice.price).to eq(50000)
  #     end
  #   end
end
