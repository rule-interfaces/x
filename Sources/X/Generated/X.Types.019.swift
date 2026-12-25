public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteScheduledBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteScheduledBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteScheduledBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoLiveScheduledBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GoLiveScheduledBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GoLiveScheduledBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
