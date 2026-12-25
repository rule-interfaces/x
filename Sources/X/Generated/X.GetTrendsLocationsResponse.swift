public import JSON
public import JSON_Macros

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
