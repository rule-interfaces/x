public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikeWithPostAuthor: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var likedTweetId: String?
        public var timestampMs: Int64?
        public var tweetAuthorId: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, likedTweetId: String? = nil, timestampMs: Int64? = nil, tweetAuthorId: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.likedTweetId = likedTweetId
            self.timestampMs = timestampMs
            self.tweetAuthorId = tweetAuthorId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddListsMemberResponseData: Hashable, Sendable, JSON.Coded {
        public var isMember: Bool

        public init(isMember: Bool) {
            self.isMember = isMember
        }
    }
}
