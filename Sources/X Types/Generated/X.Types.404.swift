public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileModificationComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userProfileModification: X.UserProfileModificationObjectSchema

        public init(userProfileModification: X.UserProfileModificationObjectSchema) {
            self.userProfileModification = userProfileModification
        }
    }
}
