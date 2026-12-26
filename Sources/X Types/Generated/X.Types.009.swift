public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActivitySubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetActivitySubscriptionsResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.GetActivitySubscriptionsResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
