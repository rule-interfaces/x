public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var headline: String?
        public var hook: String?
        public var summary: String?

        public init(category: String? = nil, headline: String? = nil, hook: String? = nil, summary: String? = nil) {
            self.category = category
            self.headline = headline
            self.hook = hook
            self.summary = summary
        }
    }
}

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
