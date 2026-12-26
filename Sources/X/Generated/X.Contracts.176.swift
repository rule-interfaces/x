public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Search {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Search {
    public var stream: X.Path.Tweets.Search.Stream { .init(contract: contract) }
}

extension X.Path.Tweets.Search.Stream {
    public func get(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.StreamPostsResponse {
        try await self.contract.tweets.search.stream.get(
            XContracts3.Tweets.Search.Stream.Request.GetQuery(
                backfillMinutes: backfillMinutes,
                startTime: startTime,
                endTime: endTime,
                tweetFields: tweetFields,
                expansions: expansions,
                mediaFields: mediaFields,
                pollFields: pollFields,
                userFields: userFields,
                placeFields: placeFields
            )
        ).body
    }

    public func getReply(
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Search.Stream.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Stream.Reply.GetHeaders, X.StreamPostsResponse> {
        try await self.contract.tweets.search.stream.get(
            XContracts3.Tweets.Search.Stream.Request.GetQuery(
                backfillMinutes: backfillMinutes,
                startTime: startTime,
                endTime: endTime,
                tweetFields: tweetFields,
                expansions: expansions,
                mediaFields: mediaFields,
                pollFields: pollFields,
                userFields: userFields,
                placeFields: placeFields
            )
        )
    }
}
