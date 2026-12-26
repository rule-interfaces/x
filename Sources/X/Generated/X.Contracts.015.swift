public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Activity {
    public struct Subscription: Sendable {
        package let contract: XContracts.API
        package let subscriptionId: String
    }
}

extension X.Path.Activity {
    public func subscription(_ subscriptionId: String) -> X.Path.Activity.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension X.Path.Activity.Subscription {
    public func replace(tag: String? = nil, webhookId: String? = nil) async throws(X.Failure) -> X.UpdateActivitySubscriptionResponse {
        try await self.contract.activity.subscriptions.replace(subscriptionId: self.subscriptionId, XContracts1.Activity.Subscriptions.Request.Replace(tag: tag, webhookId: webhookId)).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteActivitySubscriptionResponse { try await self.contract.activity.subscriptions.delete(subscriptionId: self.subscriptionId).body }

    public func replaceReply(
        tag: String? = nil,
        webhookId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders, X.UpdateActivitySubscriptionResponse> {
        try await self.contract.activity.subscriptions.replace(subscriptionId: self.subscriptionId, XContracts1.Activity.Subscriptions.Request.Replace(tag: tag, webhookId: webhookId))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders, X.DeleteActivitySubscriptionResponse> {
        try await self.contract.activity.subscriptions.delete(subscriptionId: self.subscriptionId)
    }
}
