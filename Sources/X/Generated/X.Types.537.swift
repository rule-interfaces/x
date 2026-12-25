public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userDelete: X.UserComplianceSchema

        public init(userDelete: X.UserComplianceSchema) {
            self.userDelete = userDelete
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUndeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userUndelete: X.UserComplianceSchema

        public init(userUndelete: X.UserComplianceSchema) {
            self.userUndelete = userUndelete
        }
    }
}
