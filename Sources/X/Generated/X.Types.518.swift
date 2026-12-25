public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaPublicMetrics: Hashable, Sendable, JSON.Coded {
        public var viewCount: Int64

        public init(viewCount: Int64) {
            self.viewCount = viewCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaRevenue: Hashable, Sendable, JSON.Coded {
        public var amountMicros: Int64
        public var currencyCode: String

        public init(amountMicros: Int64, currencyCode: String) {
            self.amountMicros = amountMicros
            self.currencyCode = currencyCode
        }
    }
}
