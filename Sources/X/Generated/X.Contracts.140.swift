public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Sources {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Sources {
    public func callAsFunction(_ id: String) -> X.Path.Sources.Item { .init(contract: contract, id: id) }
}

extension X.Path.Sources.Item {
    public func get() async throws(X.Failure) -> X.GetSourceResponse { try await self.contract.sources.get(id: self.id).body }

    public func replace(name: String) async throws(X.Failure) -> X.UpdateSourceResponse { try await self.contract.sources.replace(id: self.id, XContracts2.Sources.Request.Replace(name: name)).body }

    public func delete() async throws(X.Failure) -> X.DeleteSourceResponse { try await self.contract.sources.delete(id: self.id).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.Reply.GetIdHeaders, X.GetSourceResponse> { try await self.contract.sources.get(id: self.id) }

    public func replaceReply(name: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.Reply.ReplaceHeaders, X.UpdateSourceResponse> {
        try await self.contract.sources.replace(id: self.id, XContracts2.Sources.Request.Replace(name: name))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Sources.Reply.DeleteHeaders, X.DeleteSourceResponse> { try await self.contract.sources.delete(id: self.id) }
}
