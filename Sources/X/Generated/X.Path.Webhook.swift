extension X.Path {
    public struct Webhook: Sendable {
        let contract: X.API
        let webhookId: String
        public func replace() async throws(X.Failure) -> X.ValidateWebhooksResponse { try await self.contract.webhooks.replace(webhookId: self.webhookId) }
        public func delete() async throws(X.Failure) -> X.DeleteWebhooksResponse { try await self.contract.webhooks.delete(webhookId: self.webhookId) }
    }
}
