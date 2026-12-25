public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Usage: Sendable {
        let contract: X.API
        public var credits: X.Path.Usage.Credits { .init(contract: contract) }
        public var tweets: X.Path.Usage.Tweets { .init(contract: contract) }

        public struct Credits: Sendable {
            let contract: X.API
            public func get() async throws(X.Failure) -> X.GetUsageCreditsResponse { try await self.contract.usage.credits.get().body }
            public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Usage.Credits.Reply.GetHeaders, X.GetUsageCreditsResponse> { try await self.contract.usage.credits.get() }
        }

        public struct Tweets: Sendable {
            let contract: X.API
            public func get(days: Int64? = nil, usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>? = nil) async throws(X.Failure) -> X.GetUsageResponse {
                try await self.contract.usage.tweets.get(X.API.Usage.Tweets.Request.GetQuery(days: days, usageFields: usageFields)).body
            }
            public func getReply(
                days: Int64? = nil,
                usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Usage.Tweets.Reply.GetHeaders, X.GetUsageResponse> {
                try await self.contract.usage.tweets.get(X.API.Usage.Tweets.Request.GetQuery(days: days, usageFields: usageFields))
            }
        }
    }
}
