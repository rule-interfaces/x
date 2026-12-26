public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Item {
    public struct QuoteTweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Tweets.Item {
    public var quoteTweets: X.Path.Tweets.Item.QuoteTweets { .init(contract: contract, id: id) }
}

extension X.Path.Tweets.Item.QuoteTweets {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        exclude: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsQuotedPostsResponse {
        try await self.contract.tweets.quoteTweets.get(
            id: self.id,
            XContracts3.Tweets.QuoteTweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                exclude: exclude,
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
        exclude: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.Exclude>? = nil,
        postFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Tweets.QuoteTweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.QuoteTweets.Reply.GetHeaders, X.GetPostsQuotedPostsResponse> {
        try await self.contract.tweets.quoteTweets.get(
            id: self.id,
            XContracts3.Tweets.QuoteTweets.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                exclude: exclude,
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
