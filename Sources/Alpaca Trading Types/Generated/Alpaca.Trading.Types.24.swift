public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Alpaca.Trading {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletFeeEstimateResponse: Hashable, Sendable, JSON.Coded {
        public var fee: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var networkFee: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(fee: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, networkFee: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.fee = fee
            self.networkFee = networkFee
        }
    }
}
