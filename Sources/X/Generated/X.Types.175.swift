public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersPinnedListsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.List]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetUsersPinnedListsResponse.Meta?

        public init(data: [X.List]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetUsersPinnedListsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetUsersPinnedListsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinListResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.PinListResponseData?
        public var errors: [X.Problem]?

        public init(data: X.PinListResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
