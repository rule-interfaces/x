public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByConversationIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateDirectMessagesByConversationIdResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateDirectMessagesByConversationIdResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDirectMessagesEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.DmEvent]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetDirectMessagesEventsResponse.Meta?

        public init(data: [X.DmEvent]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetDirectMessagesEventsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetDirectMessagesEventsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var previousToken: String?
        public var resultCount: Int64?

        public init(nextToken: String? = nil, previousToken: String? = nil, resultCount: Int64? = nil) {
            self.nextToken = nextToken
            self.previousToken = previousToken
            self.resultCount = resultCount
        }
    }
}
