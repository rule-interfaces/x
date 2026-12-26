public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Blocking: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var blocking: X.Path.Users.Item.Blocking { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Blocking {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersBlockingResponse {
        try await self.contract.users.blocking.get(
            id: self.id,
            XContracts3.Users.Blocking.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func create(targetUserId: String) async throws(X.Failure) -> X.UsersIdBlockResponse {
        try await self.contract.users.blocking.create(id: self.id, XContracts3.Users.Blocking.Request.Create(targetUserId: targetUserId)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Blocking.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Blocking.Reply.GetHeaders, X.GetUsersBlockingResponse> {
        try await self.contract.users.blocking.get(
            id: self.id,
            XContracts3.Users.Blocking.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }

    public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Blocking.Reply.CreateHeaders, X.UsersIdBlockResponse> {
        try await self.contract.users.blocking.create(id: self.id, XContracts3.Users.Blocking.Request.Create(targetUserId: targetUserId))
    }
}
