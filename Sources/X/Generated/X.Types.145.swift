public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsageResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Usage?
        public var errors: [X.Problem]?

        public init(data: X.Usage? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersByUsernameResponse: Hashable, Sendable, JSON.Coded {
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
    public struct GetUsersByUsernamesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.User]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: [X.User]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}
