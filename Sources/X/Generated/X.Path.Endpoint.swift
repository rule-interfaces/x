extension X.Path {
    public struct Endpoint: Sendable {
        let contract: X.API
        let endpointId: String
        public func delete() async throws(X.Failure) -> X.DeleteConnectionsByEndpointResponse { try await self.contract.connections.delete(endpointId: self.endpointId) }
    }
}
