public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUnviewableSchema: Hashable, Sendable, JSON.Coded {
        public var publicTweetUnviewable: X.PostUnviewable

        public init(publicTweetUnviewable: X.PostUnviewable) {
            self.publicTweetUnviewable = publicTweetUnviewable
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRuleCountsResponseDataAllProjectClientApps: Hashable, Sendable, JSON.Coded {
        public var ruleCount: Int64
        public var clientAppId: String?

        public init(ruleCount: Int64, clientAppId: String? = nil) {
            self.ruleCount = ruleCount
            self.clientAppId = clientAppId
        }
    }
}
