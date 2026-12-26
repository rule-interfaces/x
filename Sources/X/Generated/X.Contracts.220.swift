public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Likes {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let tweetId: String
    }
}

extension X.Path.Users.Item.Likes {
    public func callAsFunction(_ tweetId: String) -> X.Path.Users.Item.Likes.Item { .init(contract: contract, id: id, tweetId: tweetId) }
}

extension X.Path.Users.Item.Likes.Item {
    public func delete() async throws(X.Failure) -> X.UnlikePostResponse { try await self.contract.users.likes.delete(id: self.id, tweetId: self.tweetId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Likes.Reply.DeleteHeaders, X.UnlikePostResponse> {
        try await self.contract.users.likes.delete(id: self.id, tweetId: self.tweetId)
    }
}
