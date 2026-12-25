extension X.Path {
    public struct Connections: Sendable {
        let contract: X.API
        public var all: X.Path.Connections.All { .init(contract: contract) }
        public func get(
            status: X.API.Connections.Request.GetQuery.Status? = nil,
            endpoints: X.Joined<X.API.Connections.Request.GetQuery.Endpoints>? = nil,
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            connectionFields: X.Joined<X.API.Connections.Request.GetQuery.ConnectionFields>? = nil
        ) async throws(X.Failure) -> X.GetConnectionHistoryResponse {
            try await self.contract.connections.get(
                X.API.Connections.Request.GetQuery(status: status, endpoints: endpoints, maxResults: maxResults, paginationToken: paginationToken, connectionFields: connectionFields)
            )
        }
        public func delete(uuids: [String]) async throws(X.Failure) -> X.DeleteConnectionsByUuidsResponse {
            try await self.contract.connections.delete(X.API.Connections.Request.DeleteRequest(uuids: uuids))
        }

        public struct All: Sendable {
            let contract: X.API
            public func delete() async throws(X.Failure) -> X.DeleteAllConnectionsResponse { try await self.contract.connections.all.delete() }
        }
    }
}
