public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.AccountActivity.Webhook.Subscriptions.All {
    public struct List: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path.AccountActivity.Webhook.Subscriptions.All {
    public var list: X.Path.AccountActivity.Webhook.Subscriptions.All.List { .init(contract: contract, webhookId: webhookId) }
}

extension X.Path.AccountActivity.Webhook.Subscriptions.All.List {
    public func get() async throws(X.Failure) -> X.GetAccountActivitySubscriptionsResponse {
        try await self.contract.accountActivity.webhooks.subscriptions.all.list.get(webhookId: self.webhookId).body
    }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.List.Reply.GetHeaders, X.GetAccountActivitySubscriptionsResponse> {
        try await self.contract.accountActivity.webhooks.subscriptions.all.list.get(webhookId: self.webhookId)
    }
}
