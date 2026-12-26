public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchUsersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.User]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.SearchUsersResponse.Meta?

        public init(data: [X.User]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.SearchUsersResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.SearchUsersResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var previousToken: String?

        public init(nextToken: String? = nil, previousToken: String? = nil) {
            self.nextToken = nextToken
            self.previousToken = previousToken
        }
    }
}
