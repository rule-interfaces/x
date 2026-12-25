public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduledCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ScheduledCall?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.ScheduledCall? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateScheduledCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateScheduledCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelScheduledCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CancelScheduledCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CancelScheduledCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
