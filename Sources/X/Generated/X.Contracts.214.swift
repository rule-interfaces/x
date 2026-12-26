public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct FollowedLists: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var followedLists: X.Path.Users.Item.FollowedLists { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.FollowedLists {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        listFields: X.Joined<XContracts3.Users.FollowedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.FollowedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersFollowedListsResponse {
        try await self.contract.users.followedLists.get(
            id: self.id,
            XContracts3.Users.FollowedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
        ).body
    }

    public func create(listId: String) async throws(X.Failure) -> X.FollowListResponse {
        try await self.contract.users.followedLists.create(id: self.id, XContracts3.Users.FollowedLists.Request.Create(listId: listId)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        listFields: X.Joined<XContracts3.Users.FollowedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.FollowedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.FollowedLists.Reply.GetHeaders, X.GetUsersFollowedListsResponse> {
        try await self.contract.users.followedLists.get(
            id: self.id,
            XContracts3.Users.FollowedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
        )
    }

    public func createReply(listId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.FollowedLists.Reply.CreateHeaders, X.FollowListResponse> {
        try await self.contract.users.followedLists.create(id: self.id, XContracts3.Users.FollowedLists.Request.Create(listId: listId))
    }
}
