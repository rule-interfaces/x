public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.FollowedLists {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let listId: String
    }
}

extension X.Path.Users.Item.FollowedLists {
    public func callAsFunction(_ listId: String) -> X.Path.Users.Item.FollowedLists.Item { .init(contract: contract, id: id, listId: listId) }
}

extension X.Path.Users.Item.FollowedLists.Item {
    public func delete() async throws(X.Failure) -> X.UnfollowListResponse { try await self.contract.users.followedLists.delete(id: self.id, listId: self.listId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.FollowedLists.Reply.DeleteHeaders, X.UnfollowListResponse> {
        try await self.contract.users.followedLists.delete(id: self.id, listId: self.listId)
    }
}
