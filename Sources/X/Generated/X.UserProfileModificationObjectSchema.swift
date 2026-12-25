public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileModificationObjectSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var newValue: String
        public var profileField: String
        public var user: X.UserProfileModificationObjectSchema.User

        public init(eventAt: String, newValue: String, profileField: String, user: X.UserProfileModificationObjectSchema.User) {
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
