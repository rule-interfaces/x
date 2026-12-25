public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchNewsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.News]?
        public var errors: [X.Problem]?
        public var meta: X.SearchNewsResponse.Meta?

        public init(data: [X.News]? = nil, errors: [X.Problem]? = nil, meta: X.SearchNewsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.SearchNewsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
