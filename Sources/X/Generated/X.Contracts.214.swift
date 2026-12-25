public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Webhooks: Sendable {
        let contract: X.API
        public var replay: X.Path.Webhooks.Replay { .init(contract: contract) }
        public func get(webhookConfigFields: X.Joined<X.API.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil) async throws(X.Failure) -> X.GetWebhooksResponse {
            try await self.contract.webhooks.get(X.API.Webhooks.Request.GetQuery(webhookConfigFields: webhookConfigFields)).body
        }
        public func create(url: String) async throws(X.Failure) -> X.CreateWebhooksResponse { try await self.contract.webhooks.create(X.API.Webhooks.Request.Create(url: url)).body }
        public func getReply(
            webhookConfigFields: X.Joined<X.API.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Webhooks.Reply.GetHeaders, X.GetWebhooksResponse> {
            try await self.contract.webhooks.get(X.API.Webhooks.Request.GetQuery(webhookConfigFields: webhookConfigFields))
        }
        public func createReply(url: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Webhooks.Reply.CreateHeaders, X.CreateWebhooksResponse> {
            try await self.contract.webhooks.create(X.API.Webhooks.Request.Create(url: url))
        }

        public struct Replay: Sendable {
            let contract: X.API
            public func create(fromDate: String, toDate: String, webhookId: String) async throws(X.Failure) -> X.CreateWebhookReplayJobResponse {
                try await self.contract.webhooks.replay.create(X.API.Webhooks.Replay.Request.Create(fromDate: fromDate, toDate: toDate, webhookId: webhookId)).body
            }
            public func createReply(
                fromDate: String,
                toDate: String,
                webhookId: String
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Webhooks.Replay.Reply.CreateHeaders, X.CreateWebhookReplayJobResponse> {
                try await self.contract.webhooks.replay.create(X.API.Webhooks.Replay.Request.Create(fromDate: fromDate, toDate: toDate, webhookId: webhookId))
            }
        }
    }
}
