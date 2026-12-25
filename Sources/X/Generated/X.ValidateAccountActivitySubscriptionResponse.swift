public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateAccountActivitySubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ValidateAccountActivitySubscriptionResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ValidateAccountActivitySubscriptionResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
