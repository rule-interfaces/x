public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Following: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var following: X.Path.Users.Item.Following { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Following {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Following.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Following.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Following.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersFollowingResponse {
        try await self.contract.users.following.get(
            id: self.id,
            XContracts3.Users.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func create(targetUserId: String) async throws(X.Failure) -> X.FollowUserResponse {
        try await self.contract.users.following.create(id: self.id, XContracts3.Users.Following.Request.Create(targetUserId: targetUserId)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Following.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Following.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Following.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Following.Reply.GetHeaders, X.GetUsersFollowingResponse> {
        try await self.contract.users.following.get(
            id: self.id,
            XContracts3.Users.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }

    public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Following.Reply.CreateHeaders, X.FollowUserResponse> {
        try await self.contract.users.following.create(id: self.id, XContracts3.Users.Following.Request.Create(targetUserId: targetUserId))
    }
}
