public import JSON
public import JSON_Macros
public import X_Types_1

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
        public var resultCount: Int32?

        public init(resultCount: Int32? = nil) {
            self.resultCount = resultCount
        }
    }
}
