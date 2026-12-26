public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.AccountActivity.Subscriptions {
    public struct Count: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.AccountActivity.Subscriptions {
    public var count: X.Path.AccountActivity.Subscriptions.Count { .init(contract: contract) }
}

extension X.Path.AccountActivity.Subscriptions.Count {
    public func get() async throws(X.Failure) -> X.GetAccountActivitySubscriptionCountResponse { try await self.contract.accountActivity.subscriptions.count.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Subscriptions.Count.Reply.GetHeaders, X.GetAccountActivitySubscriptionCountResponse> {
        try await self.contract.accountActivity.subscriptions.count.get()
    }
}
