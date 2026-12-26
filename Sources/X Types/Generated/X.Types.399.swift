public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUndeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userUndelete: X.UserComplianceSchema

        public init(userUndelete: X.UserComplianceSchema) {
            self.userUndelete = userUndelete
        }
    }
}
