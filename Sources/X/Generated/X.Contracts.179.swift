public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search {
    public struct Webhooks: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Search {
    public var webhooks: X.Path.Tweets.Search.Webhooks { .init(contract: contract) }
}

extension X.Path.Tweets.Search.Webhooks {
    public func get() async throws(X.Failure) -> X.GetWebhooksStreamLinksResponse { try await self.contract.tweets.search.webhooks.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Webhooks.Reply.GetHeaders, X.GetWebhooksStreamLinksResponse> {
        try await self.contract.tweets.search.webhooks.get()
    }
}
