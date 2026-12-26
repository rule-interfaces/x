public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_4
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Webhooks: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var webhooks: X.Path.Webhooks { .init(contract: contract) }
}

extension X.Path.Webhooks {
    public func get(webhookConfigFields: X.Joined<XContracts4.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil) async throws(X.Failure) -> X.GetWebhooksResponse {
        try await self.contract.webhooks.get(XContracts4.Webhooks.Request.GetQuery(webhookConfigFields: webhookConfigFields)).body
    }

    public func create(url: String) async throws(X.Failure) -> X.CreateWebhooksResponse { try await self.contract.webhooks.create(XContracts4.Webhooks.Request.Create(url: url)).body }

    public func getReply(
        webhookConfigFields: X.Joined<XContracts4.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Reply.GetHeaders, X.GetWebhooksResponse> {
        try await self.contract.webhooks.get(XContracts4.Webhooks.Request.GetQuery(webhookConfigFields: webhookConfigFields))
    }

    public func createReply(url: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Reply.CreateHeaders, X.CreateWebhooksResponse> {
        try await self.contract.webhooks.create(XContracts4.Webhooks.Request.Create(url: url))
    }
}
