public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_4
public import X_Types
public import X_Types_1

extension X.Path.Webhooks {
    public struct Replay: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Webhooks {
    public var replay: X.Path.Webhooks.Replay { .init(contract: contract) }
}

extension X.Path.Webhooks.Replay {
    public func create(fromDate: String, toDate: String, webhookId: String) async throws(X.Failure) -> X.CreateWebhookReplayJobResponse {
        try await self.contract.webhooks.replay.create(XContracts4.Webhooks.Replay.Request.Create(fromDate: fromDate, toDate: toDate, webhookId: webhookId)).body
    }

    public func createReply(
        fromDate: String,
        toDate: String,
        webhookId: String
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Replay.Reply.CreateHeaders, X.CreateWebhookReplayJobResponse> {
        try await self.contract.webhooks.replay.create(XContracts4.Webhooks.Replay.Request.Create(fromDate: fromDate, toDate: toDate, webhookId: webhookId))
    }
}
