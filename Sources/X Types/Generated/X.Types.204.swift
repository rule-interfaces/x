public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsCountsRecentResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetPostsCountsRecentResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.GetPostsCountsRecentResponse.Meta?

        public init(data: [X.GetPostsCountsRecentResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.GetPostsCountsRecentResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetPostsCountsRecentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var totalPostCount: Int64?

        public init(nextToken: String? = nil, totalPostCount: Int64? = nil) {
            self.nextToken = nextToken
            self.totalPostCount = totalPostCount
        }
    }
}
