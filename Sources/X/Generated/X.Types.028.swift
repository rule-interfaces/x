public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RespondToScheduledCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RespondToScheduledCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RespondToScheduledCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Call?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.Call? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}
