public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Trends: Sendable {
        let contract: X.API
        public var by: X.Path.Trends.By { .init(contract: contract) }
        public var locations: X.Path.Trends.Locations { .init(contract: contract) }

        public struct By: Sendable {
            let contract: X.API
            public var woeid: X.Path.Trends.By.Woeid { .init(contract: contract) }
            public func woeid(_ woeid: Int64) -> X.Path.Trends.By.WoeidStep { .init(contract: contract, woeid: woeid) }

            public struct Woeid: Sendable {
                let contract: X.API
            }

            public struct WoeidStep: Sendable {
                let contract: X.API
                let woeid: Int64
                public func get(maxTrends: Int64? = nil, trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil) async throws(X.Failure) -> X.GetTrendsByWoeidResponse {
                    try await self.contract.trends.by.woeid.get(woeid: self.woeid, X.API.Trends.By.Woeid.Request.GetQuery(maxTrends: maxTrends, trendFields: trendFields)).body
                }
                public func getReply(
                    maxTrends: Int64? = nil,
                    trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Trends.By.Woeid.Reply.GetHeaders, X.GetTrendsByWoeidResponse> {
                    try await self.contract.trends.by.woeid.get(woeid: self.woeid, X.API.Trends.By.Woeid.Request.GetQuery(maxTrends: maxTrends, trendFields: trendFields))
                }
            }
        }

        public struct Locations: Sendable {
            let contract: X.API
            public func get(trendLocationFields: X.Joined<X.API.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil) async throws(X.Failure) -> X.GetTrendsLocationsResponse {
                try await self.contract.trends.locations.get(X.API.Trends.Locations.Request.GetQuery(trendLocationFields: trendLocationFields)).body
            }
            public func getReply(
                trendLocationFields: X.Joined<X.API.Trends.Locations.Request.GetQuery.TrendLocationFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Trends.Locations.Reply.GetHeaders, X.GetTrendsLocationsResponse> {
                try await self.contract.trends.locations.get(X.API.Trends.Locations.Request.GetQuery(trendLocationFields: trendLocationFields))
            }
        }
    }
}
