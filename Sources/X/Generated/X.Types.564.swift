public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostNotice: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventType: String
        public var tweet: X.PostNotice.Tweet
        public var details: String?
        public var extendedDetailsUrl: String?
        public var labelTitle: String?

        public init(
            application: String,
            eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: String,
            tweet: X.PostNotice.Tweet,
            details: String? = nil,
            extendedDetailsUrl: String? = nil,
            labelTitle: String? = nil
        ) {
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
