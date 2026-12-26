public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item {
    public struct Cohosts: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts.Item {
    public var cohosts: X.Path.Broadcasts.Item.Cohosts { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Item.Cohosts {
    public func get(broadcastCohostFields: X.Joined<XContracts1.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>? = nil) async throws(X.Failure) -> X.GetBroadcastCohostsResponse {
        try await self.contract.broadcasts.cohosts.get(id: self.id, XContracts1.Broadcasts.Cohosts.Request.GetQuery(broadcastCohostFields: broadcastCohostFields)).body
    }

    public func create(userId: String) async throws(X.Failure) -> X.InviteBroadcastCohostResponse {
        try await self.contract.broadcasts.cohosts.create(id: self.id, XContracts1.Broadcasts.Cohosts.Request.Create(userId: userId)).body
    }

    public func getReply(
        broadcastCohostFields: X.Joined<XContracts1.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.GetHeaders, X.GetBroadcastCohostsResponse> {
        try await self.contract.broadcasts.cohosts.get(id: self.id, XContracts1.Broadcasts.Cohosts.Request.GetQuery(broadcastCohostFields: broadcastCohostFields))
    }

    public func createReply(userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders, X.InviteBroadcastCohostResponse> {
        try await self.contract.broadcasts.cohosts.create(id: self.id, XContracts1.Broadcasts.Cohosts.Request.Create(userId: userId))
    }
}
