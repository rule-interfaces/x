public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteBroadcastChatUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnmuteBroadcastChatUserResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnmuteBroadcastChatUserResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBroadcastChatResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.BroadcastChatMessage]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetBroadcastChatResponse.Meta?

        public init(data: [X.BroadcastChatMessage]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetBroadcastChatResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetBroadcastChatResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int64?

        public init(nextToken: String? = nil, resultCount: Int64? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
