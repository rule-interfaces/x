public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDirectMessagesEventsByIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DmEvent?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.DmEvent? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDirectMessagesEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteDirectMessagesEventsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteDirectMessagesEventsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
