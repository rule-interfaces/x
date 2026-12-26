public import JSON
public import JSON_Macros
public import X_Types_1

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
