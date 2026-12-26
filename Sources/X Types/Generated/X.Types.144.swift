public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDirectMessagesEventsByConversationIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.DmEvent]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetDirectMessagesEventsByConversationIdResponse.Meta?

        public init(data: [X.DmEvent]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetDirectMessagesEventsByConversationIdResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetDirectMessagesEventsByConversationIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var previousToken: String?
        public var resultCount: Int32?

        public init(nextToken: String? = nil, previousToken: String? = nil, resultCount: Int32? = nil) {
            self.nextToken = nextToken
            self.previousToken = previousToken
            self.resultCount = resultCount
        }
    }
}
