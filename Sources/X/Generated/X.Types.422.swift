public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var source: X.User?
        public var target: X.User?

        public init(source: X.User? = nil, target: X.User? = nil) {
            self.source = source
            self.target = target
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDeleteActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var authorId: String
        public var id: String

        public init(authorId: String, id: String) {
            self.authorId = authorId
            self.id = id
        }
    }
}
