public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Firehose {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Firehose {
    public var stream: X.Path.Tweets.Firehose.Stream { .init(contract: contract) }
}

extension X.Path.Tweets.Firehose.Stream {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamPostsFirehoseResponse {
        try await self.contract.tweets.firehose.stream.get(
            XContracts3.Tweets.Firehose.Stream.Request.GetQuery(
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
        tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Firehose.Stream.Reply.GetHeaders, X.StreamPostsFirehoseResponse> {
        try await self.contract.tweets.firehose.stream.get(
            XContracts3.Tweets.Firehose.Stream.Request.GetQuery(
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
