public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBotsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.User]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetBotsResponse.Meta?

        public init(data: [X.User]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetBotsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetBotsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var maxBots: Int64?
        public var resultCount: Int64?

        public init(maxBots: Int64? = nil, resultCount: Int64? = nil) {
            self.maxBots = maxBots
            self.resultCount = resultCount
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBotResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateBotResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateBotResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
