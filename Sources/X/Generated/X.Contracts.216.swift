public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Followers: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var followers: X.Path.Users.Item.Followers { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Followers {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersFollowersResponse {
        try await self.contract.users.followers.get(
            id: self.id,
            XContracts3.Users.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        userFields: X.Joined<XContracts3.Users.Followers.Request.GetQuery.UserFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Followers.Request.GetQuery.Expansions>? = nil,
        postFields: X.Joined<XContracts3.Users.Followers.Request.GetQuery.PostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Followers.Reply.GetHeaders, X.GetUsersFollowersResponse> {
        try await self.contract.users.followers.get(
            id: self.id,
            XContracts3.Users.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
        )
    }
}
