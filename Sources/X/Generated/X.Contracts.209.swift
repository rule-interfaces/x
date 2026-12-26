public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Bookmarks {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let tweetId: String
    }
}

extension X.Path.Users.Item.Bookmarks {
    public func callAsFunction(_ tweetId: String) -> X.Path.Users.Item.Bookmarks.Item { .init(contract: contract, id: id, tweetId: tweetId) }
}

extension X.Path.Users.Item.Bookmarks.Item {
    public func delete() async throws(X.Failure) -> X.DeleteUsersBookmarkResponse { try await self.contract.users.bookmarks.delete(id: self.id, tweetId: self.tweetId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.DeleteHeaders, X.DeleteUsersBookmarkResponse> {
        try await self.contract.users.bookmarks.delete(id: self.id, tweetId: self.tweetId)
    }
}
