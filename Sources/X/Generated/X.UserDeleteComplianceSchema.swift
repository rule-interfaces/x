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
