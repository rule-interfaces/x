public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUnsuspendComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userUnsuspend: X.UserComplianceSchema

        public init(userUnsuspend: X.UserComplianceSchema) {
            self.userUnsuspend = userUnsuspend
        }
    }
}
