public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
