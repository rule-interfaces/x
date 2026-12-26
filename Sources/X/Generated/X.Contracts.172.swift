public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Sample10 {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Sample10 {
    public var stream: X.Path.Tweets.Sample10.Stream { .init(contract: contract) }
}

extension X.Path.Tweets.Sample10.Stream {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamPostsSample10Response {
        try await self.contract.tweets.sample10.stream.get(
            XContracts3.Tweets.Sample10.Stream.Request.GetQuery(
                partition: partition,
                backfillMinutes: backfillMinutes,
                tweetFields: tweetFields,
                expansions: expansions,
                mediaFields: mediaFields,
                pollFields: pollFields,
                userFields: userFields,
                placeFields: placeFields,
                startTime: startTime,
                endTime: endTime
            )
        ).body
    }

    public func getReply(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Sample10.Stream.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Sample10.Stream.Reply.GetHeaders, X.StreamPostsSample10Response> {
        try await self.contract.tweets.sample10.stream.get(
            XContracts3.Tweets.Sample10.Stream.Request.GetQuery(
                partition: partition,
                backfillMinutes: backfillMinutes,
                tweetFields: tweetFields,
                expansions: expansions,
                mediaFields: mediaFields,
                pollFields: pollFields,
                userFields: userFields,
                placeFields: placeFields,
                startTime: startTime,
                endTime: endTime
            )
        )
    }
}
