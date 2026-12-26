public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersListMembershipsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.List]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetUsersListMembershipsResponse.Meta?

        public init(data: [X.List]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetUsersListMembershipsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetUsersListMembershipsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var previousToken: String?
        public var resultCount: Int32?

        public init(nextToken: String? = nil, previousToken: String? = nil, resultCount: Int32? = nil) {
            self.nextToken = nextToken
            self.previousToken = previousToken
            self.resultCount = resultCount
        }
    }
}
