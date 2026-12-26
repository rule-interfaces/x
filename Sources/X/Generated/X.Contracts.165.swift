public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Firehose.Stream.Lang {
    public struct Ko: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Firehose.Stream.Lang {
    public var ko: X.Path.Tweets.Firehose.Stream.Lang.Ko { .init(contract: contract) }
}

extension X.Path.Tweets.Firehose.Stream.Lang.Ko {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> X.StreamPostsFirehoseKoResponse {
        try await self.contract.tweets.firehose.stream.lang.ko.get(
            XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery(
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
        tweetFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Firehose.Stream.Lang.Ko.Reply.GetHeaders, X.StreamPostsFirehoseKoResponse> {
        try await self.contract.tweets.firehose.stream.lang.ko.get(
            XContracts3.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery(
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
