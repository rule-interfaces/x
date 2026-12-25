public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditComplianceObjectSchema: Hashable, Sendable, JSON.Coded {
        public var editTweetIds: [String]
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var initialTweetId: String
        public var tweet: X.PostEditComplianceObjectSchema.Tweet

        public init(editTweetIds: [String], eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, initialTweetId: String, tweet: X.PostEditComplianceObjectSchema.Tweet) {
            self.editTweetIds = editTweetIds
            self.eventAt = eventAt
            self.initialTweetId = initialTweetId
            self.tweet = tweet
        }
    }
}

extension X.PostEditComplianceObjectSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tweet: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
