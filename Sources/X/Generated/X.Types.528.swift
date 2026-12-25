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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostUndropComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var undrop: X.PostComplianceSchema

        public init(undrop: X.PostComplianceSchema) {
            self.undrop = undrop
        }
    }
}
