public import JSON
public import JSON_Macros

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
