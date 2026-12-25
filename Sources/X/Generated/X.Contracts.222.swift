public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Webhook: Sendable {
        let contract: X.API
        let webhookId: String
        public func replace() async throws(X.Failure) -> X.ValidateWebhooksResponse { try await self.contract.webhooks.replace(webhookId: self.webhookId).body }
        public func delete() async throws(X.Failure) -> X.DeleteWebhooksResponse { try await self.contract.webhooks.delete(webhookId: self.webhookId).body }
        public func replaceReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Webhooks.Reply.ReplaceHeaders, X.ValidateWebhooksResponse> {
            try await self.contract.webhooks.replace(webhookId: self.webhookId)
        }
        public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Webhooks.Reply.DeleteHeaders, X.DeleteWebhooksResponse> {
            try await self.contract.webhooks.delete(webhookId: self.webhookId)
        }
    }
}
