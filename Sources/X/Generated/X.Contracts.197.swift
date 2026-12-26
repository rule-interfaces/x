public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Me {
    public struct Following: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Users.Me {
    public var following: X.Path.Users.Me.Following { .init(contract: contract) }
}

extension X.Path.Users.Me.Following {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersMeFollowingResponse {
        try await self.contract.users.me.following.get(
            XContracts3.Users.Me.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Me.Following.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Me.Following.Reply.GetHeaders, X.GetUsersMeFollowingResponse> {
        try await self.contract.users.me.following.get(
            XContracts3.Users.Me.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
