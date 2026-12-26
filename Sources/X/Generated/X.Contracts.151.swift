public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Trends.By {
    public struct WoeidStep: Sendable {
        package let contract: XContracts.API
        package let woeid: Int32
    }
}

extension X.Path.Trends.By {
    public func woeid(_ woeid: Int32) -> X.Path.Trends.By.WoeidStep { .init(contract: contract, woeid: woeid) }
}

extension X.Path.Trends.By.WoeidStep {
    public func get(maxTrends: Int32? = nil, trendFields: X.Joined<XContracts2.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil) async throws(X.Failure) -> X.GetTrendsByWoeidResponse {
        try await self.contract.trends.by.woeid.get(woeid: self.woeid, XContracts2.Trends.By.Woeid.Request.GetQuery(maxTrends: maxTrends, trendFields: trendFields)).body
    }

    public func getReply(
        maxTrends: Int32? = nil,
        trendFields: X.Joined<XContracts2.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Trends.By.Woeid.Reply.GetHeaders, X.GetTrendsByWoeidResponse> {
        try await self.contract.trends.by.woeid.get(woeid: self.woeid, XContracts2.Trends.By.Woeid.Request.GetQuery(maxTrends: maxTrends, trendFields: trendFields))
    }
}
