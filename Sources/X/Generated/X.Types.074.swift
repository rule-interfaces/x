public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCommunitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Community]?
        public var errors: [X.Problem]?
        public var meta: X.SearchCommunitiesResponse.Meta?

        public init(data: [X.Community]? = nil, errors: [X.Problem]? = nil, meta: X.SearchCommunitiesResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.SearchCommunitiesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommunitiesByIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Community?
        public var errors: [X.Problem]?

        public init(data: X.Community? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
