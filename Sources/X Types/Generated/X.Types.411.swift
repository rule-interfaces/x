public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTakedownComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: X.UserTakedownComplianceSchema.User
        public var withheldInCountries: [String]

        public init(eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: X.UserTakedownComplianceSchema.User, withheldInCountries: [String]) {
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
