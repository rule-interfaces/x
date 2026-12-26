public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweets.Item {
    public struct LikingUsers: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Tweets.Item {
    public var likingUsers: X.Path.Tweets.Item.LikingUsers { .init(contract: contract, id: id) }
}

extension X.Path.Tweets.Item.LikingUsers {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetPostsLikingUsersResponse {
        try await self.contract.tweets.likingUsers.get(
            id: self.id,
            XContracts3.Tweets.LikingUsers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Tweets.LikingUsers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.LikingUsers.Reply.GetHeaders, X.GetPostsLikingUsersResponse> {
        try await self.contract.tweets.likingUsers.get(
            id: self.id,
            XContracts3.Tweets.LikingUsers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
