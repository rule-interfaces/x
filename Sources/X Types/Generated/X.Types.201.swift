public import JSON
public import JSON_Macros
public import X_Types_1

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostsAnalyticsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Analytics]?
        public var errors: [X.Problem]?

        public init(data: [X.Analytics]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
