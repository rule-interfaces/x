public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search {
    public struct All: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Search {
    public var all: X.Path.Tweets.Search.All { .init(contract: contract) }
}

extension X.Path.Tweets.Search.All {
    public func get(
        query: String,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        sortOrder: XContracts3.Tweets.Search.All.Request.GetQuery.SortOrder? = nil,
        postFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.SearchPostsAllResponse {
        try await self.contract.tweets.search.all.get(
            XContracts3.Tweets.Search.All.Request.GetQuery(
                query: query,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                maxResults: maxResults,
                nextToken: nextToken,
                paginationToken: paginationToken,
                sortOrder: sortOrder,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        ).body
    }

    public func getReply(
        query: String,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        sortOrder: XContracts3.Tweets.Search.All.Request.GetQuery.SortOrder? = nil,
        postFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.All.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.All.Reply.GetHeaders, X.SearchPostsAllResponse> {
        try await self.contract.tweets.search.all.get(
            XContracts3.Tweets.Search.All.Request.GetQuery(
                query: query,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
                maxResults: maxResults,
                nextToken: nextToken,
                paginationToken: paginationToken,
                sortOrder: sortOrder,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        )
    }
}
