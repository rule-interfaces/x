public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Activity {
    public struct Subscriptions: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Activity {
    public var subscriptions: X.Path.Activity.Subscriptions { .init(contract: contract) }
}

extension X.Path.Activity.Subscriptions {
    public func get(maxResults: Int32? = nil, paginationToken: String? = nil, userId: String? = nil) async throws(X.Failure) -> X.GetActivitySubscriptionsResponse {
        try await self.contract.activity.subscriptions.get(XContracts1.Activity.Subscriptions.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userId: userId)).body
    }

    public func create(
        eventType: String,
        filter: X.CreateActivitySubscriptionFilter,
        expiresAt: String? = nil,
        tag: String? = nil,
        webhookId: String? = nil
    ) async throws(X.Failure) -> X.CreateActivitySubscriptionResponse {
        try await self.contract.activity.subscriptions.create(
            XContracts1.Activity.Subscriptions.Request.Create(eventType: eventType, filter: filter, expiresAt: expiresAt, tag: tag, webhookId: webhookId)
        ).body
    }

    public func delete(ids: X.Joined<String>) async throws(X.Failure) -> X.DeleteActivitySubscriptionsByIdsResponse {
        try await self.contract.activity.subscriptions.delete(XContracts1.Activity.Subscriptions.Request.DeleteQuery(ids: ids)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.GetHeaders, X.GetActivitySubscriptionsResponse> {
        try await self.contract.activity.subscriptions.get(XContracts1.Activity.Subscriptions.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userId: userId))
    }

    public func createReply(
        eventType: String,
        filter: X.CreateActivitySubscriptionFilter,
        expiresAt: String? = nil,
        tag: String? = nil,
        webhookId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.CreateHeaders, X.CreateActivitySubscriptionResponse> {
        try await self.contract.activity.subscriptions.create(
            XContracts1.Activity.Subscriptions.Request.Create(eventType: eventType, filter: filter, expiresAt: expiresAt, tag: tag, webhookId: webhookId)
        )
    }

    public func deleteReply(
        ids: X.Joined<String>
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders, X.DeleteActivitySubscriptionsByIdsResponse> {
        try await self.contract.activity.subscriptions.delete(XContracts1.Activity.Subscriptions.Request.DeleteQuery(ids: ids))
    }
}
