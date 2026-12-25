public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ValidateWebhooksResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ValidateWebhooksResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
