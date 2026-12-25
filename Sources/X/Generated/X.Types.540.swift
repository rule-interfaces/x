public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileModificationComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var userProfileModification: X.UserProfileModificationObjectSchema

        public init(userProfileModification: X.UserProfileModificationObjectSchema) {
            self.userProfileModification = userProfileModification
        }
    }
}
