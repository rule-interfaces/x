public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Sample {
    public struct Stream: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Tweets.Sample {
    public var stream: X.Path.Tweets.Sample.Stream { .init(contract: contract) }
}

extension X.Path.Tweets.Sample.Stream {
    public func get(
        backfillMinutes: Int32? = nil,
        tweetFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.StreamPostsSampleResponse {
        try await self.contract.tweets.sample.stream.get(
            XContracts3.Tweets.Sample.Stream.Request.GetQuery(
                backfillMinutes: backfillMinutes,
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
        tweetFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.TweetFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.Expansions>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.PollFields>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.UserFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Sample.Stream.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Sample.Stream.Reply.GetHeaders, X.StreamPostsSampleResponse> {
        try await self.contract.tweets.sample.stream.get(
            XContracts3.Tweets.Sample.Stream.Request.GetQuery(
                backfillMinutes: backfillMinutes,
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
