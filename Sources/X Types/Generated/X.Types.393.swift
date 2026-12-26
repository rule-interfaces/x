public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var tweetEdit: X.PostEditComplianceObjectSchema

        public init(tweetEdit: X.PostEditComplianceObjectSchema) {
            self.tweetEdit = tweetEdit
        }
    }
}
