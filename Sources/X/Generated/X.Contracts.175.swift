public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search {
    public struct Recent: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Search {
    public var recent: X.Path.Tweets.Search.Recent { .init(contract: contract) }
}

extension X.Path.Tweets.Search.Recent {
    public func get(
        query: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        sortOrder: XContracts3.Tweets.Search.Recent.Request.GetQuery.SortOrder? = nil,
        postFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.SearchPostsRecentResponse {
        try await self.contract.tweets.search.recent.get(
            XContracts3.Tweets.Search.Recent.Request.GetQuery(
                query: query,
                maxResults: maxResults,
                nextToken: nextToken,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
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
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        paginationToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceId: String? = nil,
        untilId: String? = nil,
        sortOrder: XContracts3.Tweets.Search.Recent.Request.GetQuery.SortOrder? = nil,
        postFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.Recent.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Recent.Reply.GetHeaders, X.SearchPostsRecentResponse> {
        try await self.contract.tweets.search.recent.get(
            XContracts3.Tweets.Search.Recent.Request.GetQuery(
                query: query,
                maxResults: maxResults,
                nextToken: nextToken,
                paginationToken: paginationToken,
                startTime: startTime,
                endTime: endTime,
                sinceId: sinceId,
                untilId: untilId,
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
