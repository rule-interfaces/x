public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsageCreditsResponseDataFreeGrants: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var expiresAt: String?

        public init(amount: Double, expiresAt: String? = nil) {
            self.amount = amount
            self.expiresAt = expiresAt
        }
    }
}
