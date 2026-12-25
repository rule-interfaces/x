public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var user: X.UserComplianceSchema.User

        public init(eventAt: String, user: X.UserComplianceSchema.User) {
            self.eventAt = eventAt
            self.user = user
        }
    }
}

extension X.UserComplianceSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
