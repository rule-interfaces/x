public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProtectComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userProtect: X.UserComplianceSchema

        public init(userProtect: X.UserComplianceSchema) {
            self.userProtect = userProtect
        }
    }
}
