public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsCountsAllResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetPostsCountsAllResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.GetPostsCountsAllResponse.Meta?

        public init(data: [X.GetPostsCountsAllResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.GetPostsCountsAllResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetPostsCountsAllResponse {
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
