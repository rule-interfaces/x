public import HTTP
public import HTTP_Router_Reply
public import JSON
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.AccountActivity.Webhook.Subscriptions {
    public struct All: Sendable {
        package let contract: XContracts.API
        package let webhookId: String
    }
}

extension X.Path.AccountActivity.Webhook.Subscriptions {
    public var all: X.Path.AccountActivity.Webhook.Subscriptions.All { .init(contract: contract, webhookId: webhookId) }
}

extension X.Path.AccountActivity.Webhook.Subscriptions.All {
    public func get() async throws(X.Failure) -> X.ValidateAccountActivitySubscriptionResponse {
        try await self.contract.accountActivity.webhooks.subscriptions.all.get(webhookId: self.webhookId).body
    }

    public func create(_ request: JSON) async throws(X.Failure) -> X.CreateAccountActivitySubscriptionResponse {
        try await self.contract.accountActivity.webhooks.subscriptions.all.create(webhookId: self.webhookId, request).body
    }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders, X.ValidateAccountActivitySubscriptionResponse> {
        try await self.contract.accountActivity.webhooks.subscriptions.all.get(webhookId: self.webhookId)
    }

    public func createReply(
        _ request: JSON
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders, X.CreateAccountActivitySubscriptionResponse> {
        try await self.contract.accountActivity.webhooks.subscriptions.all.create(webhookId: self.webhookId, request)
    }
}
