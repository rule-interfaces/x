public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserWithheldComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userWithheld: X.UserTakedownComplianceSchema

        public init(userWithheld: X.UserTakedownComplianceSchema) {
            self.userWithheld = userWithheld
        }
    }
}
