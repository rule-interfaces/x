public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userDelete: X.UserComplianceSchema

        public init(userDelete: X.UserComplianceSchema) {
            self.userDelete = userDelete
        }
    }
}
