public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScheduledBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateScheduledBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateScheduledBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduledBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetScheduledBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetScheduledBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateScheduledBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateScheduledBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
