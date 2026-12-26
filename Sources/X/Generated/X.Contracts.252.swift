public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_4
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Webhook: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path {
    public func webhook(_ webhookId: String) -> X.Path.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension X.Path.Webhook {
    public func replace() async throws(X.Failure) -> X.ValidateWebhooksResponse { try await self.contract.webhooks.replace(webhookId: self.webhookId).body }

    public func delete() async throws(X.Failure) -> X.DeleteWebhooksResponse { try await self.contract.webhooks.delete(webhookId: self.webhookId).body }

    public func replaceReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Reply.ReplaceHeaders, X.ValidateWebhooksResponse> {
        try await self.contract.webhooks.replace(webhookId: self.webhookId)
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Reply.DeleteHeaders, X.DeleteWebhooksResponse> {
        try await self.contract.webhooks.delete(webhookId: self.webhookId)
    }
}
