public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersMeResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.User?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.User? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrendsPersonalizedTrendsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.PersonalizedTrend]?
        public var errors: [X.Problem]?

        public init(data: [X.PersonalizedTrend]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersPublicKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.PublicKey]?
        public var errors: [X.Problem]?

        public init(data: [X.PublicKey]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
