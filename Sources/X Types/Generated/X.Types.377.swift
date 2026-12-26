public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var location: X.TrendActivityLocation
        public var trendName: String
        public var tweetCount: Int64?

        public init(location: X.TrendActivityLocation, trendName: String, tweetCount: Int64? = nil) {
            self.location = location
            self.trendName = trendName
            self.tweetCount = tweetCount
        }
    }
}
