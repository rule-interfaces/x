public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension X.Path {
    public struct Likes: Sendable {
        let contract: X.API
        public var compliance: X.Path.Likes.Compliance { .init(contract: contract) }
        public var firehose: X.Path.Likes.Firehose { .init(contract: contract) }
        public var sample10: X.Path.Likes.Sample10 { .init(contract: contract) }

        public struct Compliance: Sendable {
            let contract: X.API
            public var stream: X.Path.Likes.Compliance.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamLikesComplianceResponse {
                    try await self.contract.likes.compliance.stream.get(X.API.Likes.Compliance.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)).body
                }
                public func getReply(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Likes.Compliance.Stream.Reply.GetHeaders, X.StreamLikesComplianceResponse> {
                    try await self.contract.likes.compliance.stream.get(X.API.Likes.Compliance.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
                }
            }
        }

        public struct Firehose: Sendable {
            let contract: X.API
            public var stream: X.Path.Likes.Firehose.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    likeWithTweetAuthorFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
                    expansions: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
                    userFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
                    tweetFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.TweetFields>? = nil
                ) async throws(X.Failure) -> X.StreamLikesFirehoseResponse {
                    try await self.contract.likes.firehose.stream.get(
                        X.API.Likes.Firehose.Stream.Request.GetQuery(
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
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    likeWithTweetAuthorFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
                    expansions: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
                    userFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
                    tweetFields: X.Joined<X.API.Likes.Firehose.Stream.Request.GetQuery.TweetFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Likes.Firehose.Stream.Reply.GetHeaders, X.StreamLikesFirehoseResponse> {
                    try await self.contract.likes.firehose.stream.get(
                        X.API.Likes.Firehose.Stream.Request.GetQuery(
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
        }

        public struct Sample10: Sendable {
            let contract: X.API
            public var stream: X.Path.Likes.Sample10.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    likeWithTweetAuthorFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
                    expansions: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
                    userFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
                    tweetFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.TweetFields>? = nil
                ) async throws(X.Failure) -> X.StreamLikesSample10Response {
                    try await self.contract.likes.sample10.stream.get(
                        X.API.Likes.Sample10.Stream.Request.GetQuery(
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
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    likeWithTweetAuthorFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.LikeWithTweetAuthorFields>? = nil,
                    expansions: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
                    userFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
                    tweetFields: X.Joined<X.API.Likes.Sample10.Stream.Request.GetQuery.TweetFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Likes.Sample10.Stream.Reply.GetHeaders, X.StreamLikesSample10Response> {
                    try await self.contract.likes.sample10.stream.get(
                        X.API.Likes.Sample10.Stream.Request.GetQuery(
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
        }
    }
}
