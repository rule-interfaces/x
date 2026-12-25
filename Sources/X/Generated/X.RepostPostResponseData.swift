public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepostPostResponseData: Hashable, Sendable, JSON.Coded {
        public var restId: String
        public var retweeted: Bool

        public init(restId: String, retweeted: Bool) {
            self.restId = restId
            self.retweeted = retweeted
        }
    }
}
