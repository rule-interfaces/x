public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionsResponseDataSubscriptions: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}
