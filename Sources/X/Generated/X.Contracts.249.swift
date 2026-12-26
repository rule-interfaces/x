public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.SourceUser.Following {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
        package let targetUserId: String
    }
}

extension X.Path.SourceUser.Following {
    public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Following.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }
}

extension X.Path.SourceUser.Following.Item {
    public func delete() async throws(X.Failure) -> X.UnfollowUserResponse { try await self.contract.users.following.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Following.Reply.DeleteHeaders, X.UnfollowUserResponse> {
        try await self.contract.users.following.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
    }
}
