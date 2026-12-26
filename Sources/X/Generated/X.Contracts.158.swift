public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Counts {
    public struct All: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Counts {
    public var all: X.Path.Tweets.Counts.All { .init(contract: contract) }
}

extension X.Path.Tweets.Counts.All {
    public func get(
        query: String,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        granularity: XContracts3.Tweets.Counts.All.Request.GetQuery.Granularity? = nil,
        searchCountFields: String? = nil
    ) async throws(X.Failure) -> X.GetPostsCountsAllResponse {
        try await self.contract.tweets.counts.all.get(
            XContracts3.Tweets.Counts.All.Request.GetQuery(
                query: query,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                nextToken: nextToken,
                paginationToken: paginationToken,
                granularity: granularity,
                searchCountFields: searchCountFields
            )
        ).body
    }

    public func getReply(
        query: String,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        granularity: XContracts3.Tweets.Counts.All.Request.GetQuery.Granularity? = nil,
        searchCountFields: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Counts.All.Reply.GetHeaders, X.GetPostsCountsAllResponse> {
        try await self.contract.tweets.counts.all.get(
            XContracts3.Tweets.Counts.All.Request.GetQuery(
                query: query,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                nextToken: nextToken,
                paginationToken: paginationToken,
                granularity: granularity,
                searchCountFields: searchCountFields
            )
        )
    }
}
