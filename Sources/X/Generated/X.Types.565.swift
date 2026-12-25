public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUnviewable: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tweet: X.PostUnviewable.Tweet

        public init(application: String, eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, tweet: X.PostUnviewable.Tweet) {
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
