public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search.Stream.Rules {
    public struct Counts: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Search.Stream.Rules {
    public var counts: X.Path.Tweets.Search.Stream.Rules.Counts { .init(contract: contract) }
}

extension X.Path.Tweets.Search.Stream.Rules.Counts {
    public func get(rulesCountFields: String? = nil) async throws(X.Failure) -> X.GetRuleCountsResponse {
        try await self.contract.tweets.search.stream.rules.counts.get(XContracts3.Tweets.Search.Stream.Rules.Counts.Request.GetQuery(rulesCountFields: rulesCountFields)).body
    }

    public func getReply(rulesCountFields: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders, X.GetRuleCountsResponse> {
        try await self.contract.tweets.search.stream.rules.counts.get(XContracts3.Tweets.Search.Stream.Rules.Counts.Request.GetQuery(rulesCountFields: rulesCountFields))
    }
}
