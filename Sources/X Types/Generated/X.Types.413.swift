public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileModificationObjectSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var newValue: String
        public var profileField: String
        public var user: X.UserProfileModificationObjectSchema.User

        public init(eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, newValue: String, profileField: String, user: X.UserProfileModificationObjectSchema.User) {
            self.eventAt = eventAt
            self.newValue = newValue
            self.profileField = profileField
            self.user = user
        }
    }
}

extension X.UserProfileModificationObjectSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
