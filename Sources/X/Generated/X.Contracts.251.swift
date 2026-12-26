public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.SourceUser.Muting {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let sourceUserId: String
        package let targetUserId: String
    }
}

extension X.Path.SourceUser.Muting {
    public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Muting.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }
}

extension X.Path.SourceUser.Muting.Item {
    public func delete() async throws(X.Failure) -> X.UnmuteUserResponse { try await self.contract.users.muting.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Muting.Reply.DeleteHeaders, X.UnmuteUserResponse> {
        try await self.contract.users.muting.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
    }
}
