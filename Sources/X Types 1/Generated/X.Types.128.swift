public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateCommunityNotesResponseData: Hashable, Sendable, JSON.Coded {
        public var claimOpinionScore: Double?

        public init(claimOpinionScore: Double? = nil) {
            self.claimOpinionScore = claimOpinionScore
        }
    }
}
