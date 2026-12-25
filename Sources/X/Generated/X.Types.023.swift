public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Broadcast?
        public var errors: [X.Problem]?

        public init(data: X.Broadcast? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
