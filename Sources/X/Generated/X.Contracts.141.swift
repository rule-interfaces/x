public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Sources.Item {
    public struct StreamKey: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Sources.Item {
    public var streamKey: X.Path.Sources.Item.StreamKey { .init(contract: contract, id: id) }
}

extension X.Path.Sources.Item.StreamKey {
    public func get() async throws(X.Failure) -> X.GetSourceStreamKeyResponse { try await self.contract.sources.streamKey.get(id: self.id).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.StreamKey.Reply.GetHeaders, X.GetSourceStreamKeyResponse> {
        try await self.contract.sources.streamKey.get(id: self.id)
    }
}
