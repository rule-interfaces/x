public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item {
    public struct User: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let userId: String
    }
}

extension X.Path.Broadcasts.Item {
    public func user(_ userId: String) -> X.Path.Broadcasts.Item.User { .init(contract: contract, id: id, userId: userId) }
}

extension X.Path.Broadcasts.Item.User {
    public func replace(onAir: Bool) async throws(X.Failure) -> X.UpdateBroadcastCohostResponse {
        try await self.contract.broadcasts.cohosts.replace(id: self.id, userId: self.userId, XContracts1.Broadcasts.Cohosts.Request.Replace(onAir: onAir)).body
    }

    public func delete() async throws(X.Failure) -> X.RemoveBroadcastCohostResponse { try await self.contract.broadcasts.cohosts.delete(id: self.id, userId: self.userId).body }

    public func replaceReply(onAir: Bool) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders, X.UpdateBroadcastCohostResponse> {
        try await self.contract.broadcasts.cohosts.replace(id: self.id, userId: self.userId, XContracts1.Broadcasts.Cohosts.Request.Replace(onAir: onAir))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders, X.RemoveBroadcastCohostResponse> {
        try await self.contract.broadcasts.cohosts.delete(id: self.id, userId: self.userId)
    }
}
