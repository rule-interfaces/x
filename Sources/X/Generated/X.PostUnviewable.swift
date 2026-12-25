public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUnviewable: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var eventAt: String
        public var tweet: X.PostUnviewable.Tweet

        public init(application: String, eventAt: String, tweet: X.PostUnviewable.Tweet) {
            self.application = application
            self.eventAt = eventAt
            self.tweet = tweet
        }
    }
}

extension X.PostUnviewable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tweet: Hashable, Sendable, JSON.Coded {
        public var authorId: String
        public var id: String

        public init(authorId: String, id: String) {
            self.authorId = authorId
            self.id = id
        }
    }
}
