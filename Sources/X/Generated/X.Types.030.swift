public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.JoinCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.JoinCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.LeaveCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.LeaveCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitializeChatGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.InitializeChatGroupResponseData?
        public var errors: [X.Problem]?

        public init(data: X.InitializeChatGroupResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
