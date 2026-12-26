public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPostsRecentResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Post]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.SearchPostsRecentResponse.Meta?

        public init(data: [X.Post]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.SearchPostsRecentResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.SearchPostsRecentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var newestId: String?
        public var nextToken: String?
        public var oldestId: String?
        public var previousToken: String?
        public var resultCount: Int32?

        public init(newestId: String? = nil, nextToken: String? = nil, oldestId: String? = nil, previousToken: String? = nil, resultCount: Int32? = nil) {
            self.newestId = newestId
            self.nextToken = nextToken
            self.oldestId = oldestId
            self.previousToken = previousToken
            self.resultCount = resultCount
        }
    }
}
