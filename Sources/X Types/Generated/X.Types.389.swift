public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var delete: X.PostComplianceSchema

        public init(delete: X.PostComplianceSchema) {
            self.delete = delete
        }
    }
}
