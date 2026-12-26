public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Trends {
    public struct Locations: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Trends {
    public var locations: X.Path.Trends.Locations { .init(contract: contract) }
}

extension X.Path.Trends.Locations {
    public func get(trendLocationFields: X.Joined<XContracts2.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil) async throws(X.Failure) -> X.GetTrendsLocationsResponse {
        try await self.contract.trends.locations.get(XContracts2.Trends.Locations.Request.GetQuery(trendLocationFields: trendLocationFields)).body
    }

    public func getReply(
        trendLocationFields: X.Joined<XContracts2.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Trends.Locations.Reply.GetHeaders, X.GetTrendsLocationsResponse> {
        try await self.contract.trends.locations.get(XContracts2.Trends.Locations.Request.GetQuery(trendLocationFields: trendLocationFields))
    }
}
