public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalizedTrend: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var postCount: String?
        public var trendName: String?
        public var trendingSince: String?

        public init(category: String? = nil, postCount: String? = nil, trendName: String? = nil, trendingSince: String? = nil) {
            self.category = category
            self.postCount = postCount
            self.trendName = trendName
            self.trendingSince = trendingSince
        }
    }
}
