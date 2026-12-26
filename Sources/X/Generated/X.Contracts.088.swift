public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Connections {
    public struct All: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Connections {
    public var all: X.Path.Connections.All { .init(contract: contract) }
}

extension X.Path.Connections.All {
    public func delete() async throws(X.Failure) -> X.DeleteAllConnectionsResponse { try await self.contract.connections.all.delete().body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Connections.All.Reply.DeleteHeaders, X.DeleteAllConnectionsResponse> {
        try await self.contract.connections.all.delete()
    }
}
