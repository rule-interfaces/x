public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDeleteComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var delete: X.PostComplianceSchema

        public init(delete: X.PostComplianceSchema) {
            self.delete = delete
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostWithheldComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var withheld: X.PostTakedownComplianceSchema

        public init(withheld: X.PostTakedownComplianceSchema) {
            self.withheld = withheld
        }
    }
}
