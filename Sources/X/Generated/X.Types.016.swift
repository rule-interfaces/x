public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendBroadcastChatResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.SendBroadcastChatResponseData?
        public var errors: [X.Problem]?

        public init(data: X.SendBroadcastChatResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBroadcastChatMessageResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteBroadcastChatMessageResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteBroadcastChatMessageResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledBroadcastsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ListScheduledBroadcastsResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.ListScheduledBroadcastsResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
