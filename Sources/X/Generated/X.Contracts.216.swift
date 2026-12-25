public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Endpoint: Sendable {
        let contract: X.API
        let endpointId: String
        public func delete() async throws(X.Failure) -> X.DeleteConnectionsByEndpointResponse { try await self.contract.connections.delete(endpointId: self.endpointId).body }
        public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Connections.Reply.DeleteEndpointIdHeaders, X.DeleteConnectionsByEndpointResponse> {
            try await self.contract.connections.delete(endpointId: self.endpointId)
        }
    }
}
