public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Me {
    public struct Followers: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users.Me {
    public var followers: X.Path.Users.Me.Followers { .init(contract: contract) }
}

extension X.Path.Users.Me.Followers {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersMeFollowersResponse {
        try await self.contract.users.me.followers.get(
            XContracts3.Users.Me.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Me.Followers.Reply.GetHeaders, X.GetUsersMeFollowersResponse> {
        try await self.contract.users.me.followers.get(
            XContracts3.Users.Me.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
