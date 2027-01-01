public import Alpaca
public import Alpaca_Trading_Types

extension Alpaca.Trading {
    @frozen public enum Environment: Hashable {
        case paper
        case live
    }
}
