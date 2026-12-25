public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledCallsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ScheduledCall]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.ListScheduledCallsResponse.Meta?

        public init(data: [X.ScheduledCall]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.ListScheduledCallsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.ListScheduledCallsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleCallResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ScheduleCallResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ScheduleCallResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
