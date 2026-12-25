public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDropComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var drop: X.PostComplianceSchema

        public init(drop: X.PostComplianceSchema) {
            self.drop = drop
        }
    }
}
