public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProtectComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userProtect: X.UserComplianceSchema

        public init(userProtect: X.UserComplianceSchema) {
            self.userProtect = userProtect
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUnprotectComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userUnprotect: X.UserComplianceSchema

        public init(userUnprotect: X.UserComplianceSchema) {
            self.userUnprotect = userUnprotect
        }
    }
}
