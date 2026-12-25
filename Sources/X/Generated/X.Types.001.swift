public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeveloperAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetDeveloperAccountResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetDeveloperAccountResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnsureAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.EnsureAccountResponseData?
        public var errors: [X.Problem]?

        public init(data: X.EnsureAccountResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountActivitySubscriptionCountResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetAccountActivitySubscriptionCountResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetAccountActivitySubscriptionCountResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
