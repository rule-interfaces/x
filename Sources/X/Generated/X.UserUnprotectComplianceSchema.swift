public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUnprotectComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userUnprotect: X.UserComplianceSchema

        public init(userUnprotect: X.UserComplianceSchema) {
            self.userUnprotect = userUnprotect
        }
    }
}
