public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDirectMessagesEventsByParticipantIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.DmEvent]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetDirectMessagesEventsByParticipantIdResponse.Meta?

        public init(data: [X.DmEvent]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetDirectMessagesEventsByParticipantIdResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetDirectMessagesEventsByParticipantIdResponse {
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
