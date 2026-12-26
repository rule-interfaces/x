public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.AccountActivity.Webhook.User {
    public struct All: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
        package let userId: String
    }
}

extension X.Path.AccountActivity.Webhook.User {
    public var all: X.Path.AccountActivity.Webhook.User.All { .init(contract: contract, webhookId: webhookId, userId: userId) }
}

extension X.Path.AccountActivity.Webhook.User.All {
    public func delete() async throws(X.Failure) -> X.DeleteAccountActivitySubscriptionResponse {
        try await self.contract.accountActivity.webhooks.subscriptions.all.delete(webhookId: self.webhookId, userId: self.userId).body
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders, X.DeleteAccountActivitySubscriptionResponse> {
        try await self.contract.accountActivity.webhooks.subscriptions.all.delete(webhookId: self.webhookId, userId: self.userId)
    }
}
