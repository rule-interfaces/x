public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Endpoint: Sendable {
        package let contract: XContracts.API
        package let endpointId: String
    }
}

extension X.Path {
    public func endpoint(_ endpointId: String) -> X.Path.Endpoint { .init(contract: contract, endpointId: endpointId) }
}

extension X.Path.Endpoint {
    public func delete() async throws(X.Failure) -> X.DeleteConnectionsByEndpointResponse { try await self.contract.connections.delete(endpointId: self.endpointId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.Reply.DeleteEndpointIdHeaders, X.DeleteConnectionsByEndpointResponse> {
        try await self.contract.connections.delete(endpointId: self.endpointId)
    }
}
