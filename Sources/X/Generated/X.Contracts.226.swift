public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.PinnedLists {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let listId: String
    }
}

extension X.Path.Users.Item.PinnedLists {
    public func callAsFunction(_ listId: String) -> X.Path.Users.Item.PinnedLists.Item { .init(contract: contract, id: id, listId: listId) }
}

extension X.Path.Users.Item.PinnedLists.Item {
    public func delete() async throws(X.Failure) -> X.UnpinListResponse { try await self.contract.users.pinnedLists.delete(id: self.id, listId: self.listId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PinnedLists.Reply.DeleteHeaders, X.UnpinListResponse> {
        try await self.contract.users.pinnedLists.delete(id: self.id, listId: self.listId)
    }
}
