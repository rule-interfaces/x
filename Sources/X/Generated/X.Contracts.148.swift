public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Spaces.Item {
    public struct Tweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Spaces.Item {
    public var tweets: X.Path.Spaces.Item.Tweets { .init(contract: contract, id: id) }
}

extension X.Path.Spaces.Item.Tweets {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetSpacesPostsResponse {
        try await self.contract.spaces.tweets.get(
            id: self.id,
            XContracts2.Spaces.Tweets.Request.GetQuery(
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
        postFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts2.Spaces.Tweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Spaces.Tweets.Reply.GetHeaders, X.GetSpacesPostsResponse> {
        try await self.contract.spaces.tweets.get(
            id: self.id,
            XContracts2.Spaces.Tweets.Request.GetQuery(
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
