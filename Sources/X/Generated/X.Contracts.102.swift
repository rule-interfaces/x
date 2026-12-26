public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Likes.Sample10 {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes.Sample10 {
    public var stream: X.Path.Likes.Sample10.Stream { .init(contract: contract) }
}

extension X.Path.Likes.Sample10.Stream {
    public func get(
        partition: Int32,
        backfillMinutes: Int32? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
        expansions: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
        userFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
        tweetFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.TweetFields>? = nil
    ) async throws(X.Failure) -> X.StreamLikesSample10Response {
        try await self.contract.likes.sample10.stream.get(
            XContracts2.Likes.Sample10.Stream.Request.GetQuery(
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
        likeWithTweetAuthorFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
        expansions: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
        userFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
        tweetFields: X.Joined<XContracts2.Likes.Sample10.Stream.Request.GetQuery.TweetFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Likes.Sample10.Stream.Reply.GetHeaders, X.StreamLikesSample10Response> {
        try await self.contract.likes.sample10.stream.get(
            XContracts2.Likes.Sample10.Stream.Request.GetQuery(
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
