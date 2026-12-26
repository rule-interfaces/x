public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search {
    public struct Webhook: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path.Tweets.Search {
    public func webhook(_ webhookId: String) -> X.Path.Tweets.Search.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension X.Path.Tweets.Search.Webhook {
    public func update() async throws(X.Failure) -> X.CreateWebhooksStreamLinkResponse { try await self.contract.tweets.search.webhooks.update(webhookId: self.webhookId).body }

    public func delete() async throws(X.Failure) -> X.DeleteWebhooksStreamLinkResponse { try await self.contract.tweets.search.webhooks.delete(webhookId: self.webhookId).body }

    public func updateReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Webhooks.Reply.UpdateHeaders, X.CreateWebhooksStreamLinkResponse> {
        try await self.contract.tweets.search.webhooks.update(webhookId: self.webhookId)
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Webhooks.Reply.DeleteHeaders, X.DeleteWebhooksStreamLinkResponse> {
        try await self.contract.tweets.search.webhooks.delete(webhookId: self.webhookId)
    }
}
