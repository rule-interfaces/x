public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivitySubscriptionResponseDataSubscriptionFilter: Hashable, Sendable, JSON.Coded {
        public var direction: String?
        public var keyword: String?
        public var qualifiers: JSON?
        public var userId: String?

        public init(direction: String? = nil, keyword: String? = nil, qualifiers: JSON? = nil, userId: String? = nil) {
            self.direction = direction
            self.keyword = keyword
            self.qualifiers = qualifiers
            self.userId = userId
        }
    }
}
