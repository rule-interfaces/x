public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct SourceTweet: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let sourceTweetId: String
    }
}

extension X.Path.Users.Item {
    public func sourceTweet(_ sourceTweetId: String) -> X.Path.Users.Item.SourceTweet { .init(contract: contract, id: id, sourceTweetId: sourceTweetId) }
}

extension X.Path.Users.Item.SourceTweet {
    public func delete() async throws(X.Failure) -> X.UnrepostPostResponse { try await self.contract.users.retweets.delete(id: self.id, sourceTweetId: self.sourceTweetId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Retweets.Reply.DeleteHeaders, X.UnrepostPostResponse> {
        try await self.contract.users.retweets.delete(id: self.id, sourceTweetId: self.sourceTweetId)
    }
}
