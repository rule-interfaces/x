public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetAccountActivitySubscriptionsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetAccountActivitySubscriptionsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountActivitySubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateAccountActivitySubscriptionResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateAccountActivitySubscriptionResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
