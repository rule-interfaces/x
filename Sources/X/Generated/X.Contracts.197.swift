public import HTTP
public import HTTP_Router_Reply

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
            ).body
        }
        public func delete(uuids: [String]) async throws(X.Failure) -> X.DeleteConnectionsByUuidsResponse {
            try await self.contract.connections.delete(X.API.Connections.Request.DeleteRequest(uuids: uuids)).body
        }
        public func getReply(
            status: X.API.Connections.Request.GetQuery.Status? = nil,
            endpoints: X.Joined<X.API.Connections.Request.GetQuery.Endpoints>? = nil,
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            connectionFields: X.Joined<X.API.Connections.Request.GetQuery.ConnectionFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Connections.Reply.GetHeaders, X.GetConnectionHistoryResponse> {
            try await self.contract.connections.get(
                X.API.Connections.Request.GetQuery(status: status, endpoints: endpoints, maxResults: maxResults, paginationToken: paginationToken, connectionFields: connectionFields)
            )
        }
        public func deleteReply(uuids: [String]) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Connections.Reply.DeleteRequestHeaders, X.DeleteConnectionsByUuidsResponse> {
            try await self.contract.connections.delete(X.API.Connections.Request.DeleteRequest(uuids: uuids))
        }

        public struct All: Sendable {
            let contract: X.API
            public func delete() async throws(X.Failure) -> X.DeleteAllConnectionsResponse { try await self.contract.connections.all.delete().body }
            public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Connections.All.Reply.DeleteHeaders, X.DeleteAllConnectionsResponse> {
                try await self.contract.connections.all.delete()
            }
        }
    }
}
