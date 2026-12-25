public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSuspendComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userSuspend: X.UserComplianceSchema

        public init(userSuspend: X.UserComplianceSchema) {
            self.userSuspend = userSuspend
        }
    }
}
