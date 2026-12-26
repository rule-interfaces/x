public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct PinnedLists: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var pinnedLists: X.Path.Users.Item.PinnedLists { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.PinnedLists {
    public func get(
        listFields: X.Joined<XContracts3.Users.PinnedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.PinnedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersPinnedListsResponse {
        try await self.contract.users.pinnedLists.get(id: self.id, XContracts3.Users.PinnedLists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields)).body
    }

    public func create(listId: String) async throws(X.Failure) -> X.PinListResponse {
        try await self.contract.users.pinnedLists.create(id: self.id, XContracts3.Users.PinnedLists.Request.Create(listId: listId)).body
    }

    public func getReply(
        listFields: X.Joined<XContracts3.Users.PinnedLists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts3.Users.PinnedLists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PinnedLists.Reply.GetHeaders, X.GetUsersPinnedListsResponse> {
        try await self.contract.users.pinnedLists.get(id: self.id, XContracts3.Users.PinnedLists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields))
    }

    public func createReply(listId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PinnedLists.Reply.CreateHeaders, X.PinListResponse> {
        try await self.contract.users.pinnedLists.create(id: self.id, XContracts3.Users.PinnedLists.Request.Create(listId: listId))
    }
}
