public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLikesFirehoseResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.LikeWithPostAuthor?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.LikeWithPostAuthor? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLikesSample10Response: Hashable, Sendable, JSON.Coded {
        public var data: X.LikeWithPostAuthor?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.LikeWithPostAuthor? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}
