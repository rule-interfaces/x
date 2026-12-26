public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Connections: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var connections: X.Path.Connections { .init(contract: contract) }
}

extension X.Path.Connections {
    public func get(
        status: XContracts2.Connections.Request.GetQuery.Status? = nil,
        endpoints: X.Joined<XContracts2.Connections.Request.GetQuery.Endpoints>? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        connectionFields: X.Joined<XContracts2.Connections.Request.GetQuery.ConnectionFields>? = nil
    ) async throws(X.Failure) -> X.GetConnectionHistoryResponse {
        try await self.contract.connections.get(
            XContracts2.Connections.Request.GetQuery(status: status, endpoints: endpoints, maxResults: maxResults, paginationToken: paginationToken, connectionFields: connectionFields)
        ).body
    }

    public func delete(uuids: [String]) async throws(X.Failure) -> X.DeleteConnectionsByUuidsResponse {
        try await self.contract.connections.delete(XContracts2.Connections.Request.DeleteRequest(uuids: uuids)).body
    }

    public func getReply(
        status: XContracts2.Connections.Request.GetQuery.Status? = nil,
        endpoints: X.Joined<XContracts2.Connections.Request.GetQuery.Endpoints>? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        connectionFields: X.Joined<XContracts2.Connections.Request.GetQuery.ConnectionFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.GetHeaders, X.GetConnectionHistoryResponse> {
        try await self.contract.connections.get(
            XContracts2.Connections.Request.GetQuery(status: status, endpoints: endpoints, maxResults: maxResults, paginationToken: paginationToken, connectionFields: connectionFields)
        )
    }

    public func deleteReply(uuids: [String]) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.DeleteRequestHeaders, X.DeleteConnectionsByUuidsResponse> {
        try await self.contract.connections.delete(XContracts2.Connections.Request.DeleteRequest(uuids: uuids))
    }
}
