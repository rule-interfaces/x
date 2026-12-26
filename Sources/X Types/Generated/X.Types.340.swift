public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAllConnectionsResponseData: Hashable, Sendable, JSON.Coded {
        public var failedKills: Int64
        public var successfulKills: Int64
        public var results: [X.DeleteAllConnectionsResponseDataResults]?

        public init(failedKills: Int64, successfulKills: Int64, results: [X.DeleteAllConnectionsResponseDataResults]? = nil) {
            self.failedKills = failedKills
            self.successfulKills = successfulKills
            self.results = results
        }
    }
}
