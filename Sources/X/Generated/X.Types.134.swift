public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWebhooksStreamLinksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetWebhooksStreamLinksResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.GetWebhooksStreamLinksResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhooksStreamLinkResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateWebhooksStreamLinkResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateWebhooksStreamLinkResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteWebhooksStreamLinkResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteWebhooksStreamLinkResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteWebhooksStreamLinkResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
