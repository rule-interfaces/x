public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPostsFirehoseEnResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Post?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.Post? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPostsFirehoseJaResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Post?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.Post? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPostsFirehoseKoResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Post?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.Post? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}
