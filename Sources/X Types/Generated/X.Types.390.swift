public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostWithheldComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var withheld: X.PostTakedownComplianceSchema

        public init(withheld: X.PostTakedownComplianceSchema) {
            self.withheld = withheld
        }
    }
}
