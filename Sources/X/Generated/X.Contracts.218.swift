public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct LikedTweets: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var likedTweets: X.Path.Users.Item.LikedTweets { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.LikedTweets {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersLikedPostsResponse {
        try await self.contract.users.likedTweets.get(
            id: self.id,
            XContracts3.Users.LikedTweets.Request.GetQuery(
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
        postFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.LikedTweets.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.LikedTweets.Reply.GetHeaders, X.GetUsersLikedPostsResponse> {
        try await self.contract.users.likedTweets.get(
            id: self.id,
            XContracts3.Users.LikedTweets.Request.GetQuery(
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
