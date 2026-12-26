public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Source: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let sourceId: String
    }
}

extension X.Path.Users.Item {
    public func source(_ sourceId: String) -> X.Path.Users.Item.Source { .init(contract: contract, id: id, sourceId: sourceId) }
}

extension X.Path.Users.Item.Source {
    public func get() async throws(X.Failure) -> X.GetUserSourceResponse { try await self.contract.users.sources.get(id: self.id, sourceId: self.sourceId).body }

    public func replace(name: String) async throws(X.Failure) -> X.UpdateUserSourceResponse {
        try await self.contract.users.sources.replace(id: self.id, sourceId: self.sourceId, XContracts3.Users.Sources.Request.Replace(name: name)).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteUserSourceResponse { try await self.contract.users.sources.delete(id: self.id, sourceId: self.sourceId).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Sources.Reply.GetIdSourceIdHeaders, X.GetUserSourceResponse> {
        try await self.contract.users.sources.get(id: self.id, sourceId: self.sourceId)
    }

    public func replaceReply(name: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Sources.Reply.ReplaceHeaders, X.UpdateUserSourceResponse> {
        try await self.contract.users.sources.replace(id: self.id, sourceId: self.sourceId, XContracts3.Users.Sources.Request.Replace(name: name))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Sources.Reply.DeleteHeaders, X.DeleteUserSourceResponse> {
        try await self.contract.users.sources.delete(id: self.id, sourceId: self.sourceId)
    }
}
