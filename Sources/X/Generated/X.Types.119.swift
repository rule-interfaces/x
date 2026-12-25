public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrendsByWoeidResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Trend]?
        public var errors: [X.Problem]?
        public var meta: X.GetTrendsByWoeidResponse.Meta?

        public init(data: [X.Trend]? = nil, errors: [X.Problem]? = nil, meta: X.GetTrendsByWoeidResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetTrendsByWoeidResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var location: JSON?

        public init(location: JSON? = nil) {
            self.location = location
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrendsLocationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.TrendLocation]?
        public var errors: [X.Problem]?

        public init(data: [X.TrendLocation]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
