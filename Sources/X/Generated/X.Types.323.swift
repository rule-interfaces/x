public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePostsResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsageCreditsResponseData: Hashable, Sendable, JSON.Coded {
        public var freeBalance: Double
        public var freeGrants: [X.GetUsageCreditsResponseDataFreeGrants]
        public var prepaidBalance: Double
        public var totalBalance: Double

        public init(freeBalance: Double, freeGrants: [X.GetUsageCreditsResponseDataFreeGrants], prepaidBalance: Double, totalBalance: Double) {
            self.freeBalance = freeBalance
            self.freeGrants = freeGrants
            self.prepaidBalance = prepaidBalance
            self.totalBalance = totalBalance
        }
    }
}
