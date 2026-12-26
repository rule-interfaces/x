public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostTakedownComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tweet: X.PostTakedownComplianceSchema.Tweet
        public var withheldInCountries: [String]
        public var quoteTweetId: String?

        public init(eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, tweet: X.PostTakedownComplianceSchema.Tweet, withheldInCountries: [String], quoteTweetId: String? = nil) {
            self.eventAt = eventAt
            self.tweet = tweet
            self.withheldInCountries = withheldInCountries
            self.quoteTweetId = quoteTweetId
        }
    }
}

extension X.PostTakedownComplianceSchema {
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
