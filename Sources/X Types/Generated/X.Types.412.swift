public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserScrubGeoObjectSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var upToTweetId: String
        public var user: X.UserScrubGeoObjectSchema.User

        public init(eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, upToTweetId: String, user: X.UserScrubGeoObjectSchema.User) {
            self.eventAt = eventAt
            self.upToTweetId = upToTweetId
            self.user = user
        }
    }
}

extension X.UserScrubGeoObjectSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
