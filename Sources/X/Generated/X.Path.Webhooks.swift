extension X.Path {
    public struct Webhooks: Sendable {
        let contract: X.API
        public var replay: X.Path.Webhooks.Replay { .init(contract: contract) }
        public func get(webhookConfigFields: X.Joined<X.API.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil) async throws(X.Failure) -> X.GetWebhooksResponse {
            try await self.contract.webhooks.get(X.API.Webhooks.Request.GetQuery(webhookConfigFields: webhookConfigFields))
        }
        public func create(url: String) async throws(X.Failure) -> X.CreateWebhooksResponse { try await self.contract.webhooks.create(X.API.Webhooks.Request.Create(url: url)) }

        public struct Replay: Sendable {
            let contract: X.API
            public func create(fromDate: String, toDate: String, webhookId: String) async throws(X.Failure) -> X.CreateWebhookReplayJobResponse {
                try await self.contract.webhooks.replay.create(X.API.Webhooks.Replay.Request.Create(fromDate: fromDate, toDate: toDate, webhookId: webhookId))
            }
        }
    }
}
