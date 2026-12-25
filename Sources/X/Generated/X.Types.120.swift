public import JSON
public import JSON_Macros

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
