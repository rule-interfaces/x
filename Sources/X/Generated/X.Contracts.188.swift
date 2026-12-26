public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Usage {
    public struct Tweets: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Usage {
    public var tweets: X.Path.Usage.Tweets { .init(contract: contract) }
}

extension X.Path.Usage.Tweets {
    public func get(days: Int32? = nil, usageFields: X.Joined<XContracts3.Usage.Tweets.Request.GetQuery.UsageFields>? = nil) async throws(X.Failure) -> X.GetUsageResponse {
        try await self.contract.usage.tweets.get(XContracts3.Usage.Tweets.Request.GetQuery(days: days, usageFields: usageFields)).body
    }

    public func getReply(
        days: Int32? = nil,
        usageFields: X.Joined<XContracts3.Usage.Tweets.Request.GetQuery.UsageFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Usage.Tweets.Reply.GetHeaders, X.GetUsageResponse> {
        try await self.contract.usage.tweets.get(XContracts3.Usage.Tweets.Request.GetQuery(days: days, usageFields: usageFields))
    }
}
