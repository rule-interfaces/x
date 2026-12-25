public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTakedownComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: String
        public var user: X.UserTakedownComplianceSchema.User
        public var withheldInCountries: [String]

        public init(eventAt: String, user: X.UserTakedownComplianceSchema.User, withheldInCountries: [String]) {
            self.eventAt = eventAt
            self.user = user
            self.withheldInCountries = withheldInCountries
        }
    }
}

extension X.UserTakedownComplianceSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
