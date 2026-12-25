public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateUserBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateUserBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetUserBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetUserBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUserBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteUserBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteUserBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
