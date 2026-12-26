public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct OwnedLists: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var ownedLists: X.Path.Users.Item.OwnedLists { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.OwnedLists {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        listFields: X.Joined<XContracts3.Users.OwnedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.OwnedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersOwnedListsResponse {
        try await self.contract.users.ownedLists.get(
            id: self.id,
            XContracts3.Users.OwnedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        listFields: X.Joined<XContracts3.Users.OwnedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.OwnedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.OwnedLists.Reply.GetHeaders, X.GetUsersOwnedListsResponse> {
        try await self.contract.users.ownedLists.get(
            id: self.id,
            XContracts3.Users.OwnedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
        )
    }
}
