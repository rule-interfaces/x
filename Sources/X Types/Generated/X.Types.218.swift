public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Post?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var matchingRules: [X.StreamPostsResponse.MatchingRules]?

        public init(data: X.Post? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, matchingRules: [X.StreamPostsResponse.MatchingRules]? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.matchingRules = matchingRules
        }
    }
}

extension X.StreamPostsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingRules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var tag: String?

        public init(id: String, tag: String? = nil) {
            self.id = id
            self.tag = tag
        }
    }
}
