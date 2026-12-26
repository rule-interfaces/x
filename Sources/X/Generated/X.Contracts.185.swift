public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Item {
    public struct Retweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Tweets.Item {
    public var retweets: X.Path.Tweets.Item.Retweets { .init(contract: contract, id: id) }
}

extension X.Path.Tweets.Item.Retweets {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsRepostsResponse {
        try await self.contract.tweets.retweets.get(
            id: self.id,
            XContracts3.Tweets.Retweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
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
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.Retweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Retweets.Reply.GetHeaders, X.GetPostsRepostsResponse> {
        try await self.contract.tweets.retweets.get(
            id: self.id,
            XContracts3.Tweets.Retweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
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
