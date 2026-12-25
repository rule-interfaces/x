public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostNotice: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var eventAt: String
        public var eventType: String
        public var tweet: X.PostNotice.Tweet
        public var details: String?
        public var extendedDetailsUrl: String?
        public var labelTitle: String?

        public init(application: String, eventAt: String, eventType: String, tweet: X.PostNotice.Tweet, details: String? = nil, extendedDetailsUrl: String? = nil, labelTitle: String? = nil) {
            self.application = application
            self.eventAt = eventAt
            self.eventType = eventType
            self.tweet = tweet
            self.details = details
            self.extendedDetailsUrl = extendedDetailsUrl
            self.labelTitle = labelTitle
        }
    }
}

extension X.PostNotice {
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
