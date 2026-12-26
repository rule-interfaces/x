public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Likes.Firehose {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes.Firehose {
    public var stream: X.Path.Likes.Firehose.Stream { .init(contract: contract) }
}

extension X.Path.Likes.Firehose.Stream {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
        expansions: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
        userFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
        tweetFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.TweetFields>? = nil
    ) async throws(X.Failure) -> X.StreamLikesFirehoseResponse {
        try await self.contract.likes.firehose.stream.get(
            XContracts2.Likes.Firehose.Stream.Request.GetQuery(
                partition: partition,
                backfillMinutes: backfillMinutes,
                startTime: startTime,
                endTime: endTime,
                likeWithTweetAuthorFields: likeWithTweetAuthorFields,
                expansions: expansions,
                mediaFields: mediaFields,
                userFields: userFields,
                tweetFields: tweetFields
            )
        ).body
    }

    public func getReply(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
        expansions: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
        userFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
        tweetFields: X.Joined<XContracts2.Likes.Firehose.Stream.Request.GetQuery.TweetFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Likes.Firehose.Stream.Reply.GetHeaders, X.StreamLikesFirehoseResponse> {
        try await self.contract.likes.firehose.stream.get(
            XContracts2.Likes.Firehose.Stream.Request.GetQuery(
                partition: partition,
                backfillMinutes: backfillMinutes,
                startTime: startTime,
                endTime: endTime,
                likeWithTweetAuthorFields: likeWithTweetAuthorFields,
                expansions: expansions,
                mediaFields: mediaFields,
                userFields: userFields,
                tweetFields: tweetFields
            )
        )
    }
}
