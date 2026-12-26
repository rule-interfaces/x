public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Broadcast: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let broadcastId: String
    }
}

extension X.Path.Users.Item {
    public func broadcast(_ broadcastId: String) -> X.Path.Users.Item.Broadcast { .init(contract: contract, id: id, broadcastId: broadcastId) }
}

extension X.Path.Users.Item.Broadcast {
    public func get() async throws(X.Failure) -> X.GetUserBroadcastResponse { try await self.contract.users.broadcasts.get(id: self.id, broadcastId: self.broadcastId).body }

    public func delete() async throws(X.Failure) -> X.DeleteUserBroadcastResponse { try await self.contract.users.broadcasts.delete(id: self.id, broadcastId: self.broadcastId).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.Reply.GetIdBroadcastIdHeaders, X.GetUserBroadcastResponse> {
        try await self.contract.users.broadcasts.get(id: self.id, broadcastId: self.broadcastId)
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.Reply.DeleteHeaders, X.DeleteUserBroadcastResponse> {
        try await self.contract.users.broadcasts.delete(id: self.id, broadcastId: self.broadcastId)
    }
}
