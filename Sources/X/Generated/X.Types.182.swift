public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.WebhookConfig]?
        public var errors: [X.Problem]?
        public var meta: X.GetWebhooksResponse.Meta?

        public init(data: [X.WebhookConfig]? = nil, errors: [X.Problem]? = nil, meta: X.GetWebhooksResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetWebhooksResponse {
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
    public struct CreateWebhooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateWebhooksResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateWebhooksResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
