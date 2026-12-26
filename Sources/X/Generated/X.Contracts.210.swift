public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Broadcasts: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var broadcasts: X.Path.Users.Item.Broadcasts { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Broadcasts {
    public func get(paginationToken: String? = nil) async throws(X.Failure) -> X.ListUserBroadcastsResponse {
        try await self.contract.users.broadcasts.get(id: self.id, XContracts3.Users.Broadcasts.Request.GetIdQuery(paginationToken: paginationToken)).body
    }

    public func create(
        sourceId: String,
        isLowLatency: XContracts3.Users.Broadcasts.Request.Create.IsLowLatency? = nil,
        region: String? = nil
    ) async throws(X.Failure) -> X.CreateUserBroadcastResponse {
        try await self.contract.users.broadcasts.create(id: self.id, XContracts3.Users.Broadcasts.Request.Create(sourceId: sourceId, isLowLatency: isLowLatency, region: region)).body
    }

    public func getReply(paginationToken: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.Reply.GetIdQueryHeaders, X.ListUserBroadcastsResponse> {
        try await self.contract.users.broadcasts.get(id: self.id, XContracts3.Users.Broadcasts.Request.GetIdQuery(paginationToken: paginationToken))
    }

    public func createReply(
        sourceId: String,
        isLowLatency: XContracts3.Users.Broadcasts.Request.Create.IsLowLatency? = nil,
        region: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Broadcasts.Reply.CreateHeaders, X.CreateUserBroadcastResponse> {
        try await self.contract.users.broadcasts.create(id: self.id, XContracts3.Users.Broadcasts.Request.Create(sourceId: sourceId, isLowLatency: isLowLatency, region: region))
    }
}
