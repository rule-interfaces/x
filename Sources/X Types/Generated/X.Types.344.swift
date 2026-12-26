public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikeComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var delete: X.UnlikeComplianceSchema

        public init(delete: X.UnlikeComplianceSchema) {
            self.delete = delete
        }
    }
}
