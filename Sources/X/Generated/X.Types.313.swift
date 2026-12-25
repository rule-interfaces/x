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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendLocation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var countryCode: String?
        public var name: String?
        public var parentId: Int64?
        public var placeType: String?
        public var woeid: Int64?

        public init(country: String? = nil, countryCode: String? = nil, name: String? = nil, parentId: Int64? = nil, placeType: String? = nil, woeid: Int64? = nil) {
            self.country = country
            self.countryCode = countryCode
            self.name = name
            self.parentId = parentId
            self.placeType = placeType
            self.woeid = woeid
        }
    }
}
