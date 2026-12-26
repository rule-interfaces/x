public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUndropComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var undrop: X.PostComplianceSchema

        public init(undrop: X.PostComplianceSchema) {
            self.undrop = undrop
        }
    }
}
