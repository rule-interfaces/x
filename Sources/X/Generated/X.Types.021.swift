public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastCohostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateBroadcastCohostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateBroadcastCohostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveBroadcastCohostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RemoveBroadcastCohostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RemoveBroadcastCohostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastStateResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateBroadcastStateResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateBroadcastStateResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
