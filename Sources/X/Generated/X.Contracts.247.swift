public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.SourceUser.Blocking {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
        package let targetUserId: String
    }
}

extension X.Path.SourceUser.Blocking {
    public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Blocking.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }
}

extension X.Path.SourceUser.Blocking.Item {
    public func delete() async throws(X.Failure) -> X.UsersIdUnblockResponse { try await self.contract.users.blocking.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Blocking.Reply.DeleteHeaders, X.UsersIdUnblockResponse> {
        try await self.contract.users.blocking.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
    }
}
