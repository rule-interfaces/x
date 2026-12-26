public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trend: Hashable, Sendable, JSON.Coded {
        public var trendName: String?
        public var tweetCount: Int64?

        public init(trendName: String? = nil, tweetCount: Int64? = nil) {
            self.trendName = trendName
            self.tweetCount = tweetCount
        }
    }
}
