public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Muting: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var muting: X.Path.Users.Item.Muting { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Muting {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Muting.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Muting.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Muting.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersMutingResponse {
        try await self.contract.users.muting.get(
            id: self.id,
            XContracts3.Users.Muting.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func create(targetUserId: String) async throws(X.Failure) -> X.MuteUserResponse {
        try await self.contract.users.muting.create(id: self.id, XContracts3.Users.Muting.Request.Create(targetUserId: targetUserId)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Muting.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Muting.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Muting.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Muting.Reply.GetHeaders, X.GetUsersMutingResponse> {
        try await self.contract.users.muting.get(
            id: self.id,
            XContracts3.Users.Muting.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }

    public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Muting.Reply.CreateHeaders, X.MuteUserResponse> {
        try await self.contract.users.muting.create(id: self.id, XContracts3.Users.Muting.Request.Create(targetUserId: targetUserId))
    }
}
