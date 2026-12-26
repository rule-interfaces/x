public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Bots {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Bots {
    public func callAsFunction(_ id: String) -> X.Path.Bots.Item { .init(contract: contract, id: id) }
}

extension X.Path.Bots.Item {
    public func replace(displayName: String? = nil, dmPermission: XContracts1.Bots.Request.Replace.DmPermission? = nil, handle: String? = nil) async throws(X.Failure) -> X.UpdateBotResponse {
        try await self.contract.bots.replace(id: self.id, XContracts1.Bots.Request.Replace(displayName: displayName, dmPermission: dmPermission, handle: handle)).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteBotResponse { try await self.contract.bots.delete(id: self.id).body }

    public func replaceReply(
        displayName: String? = nil,
        dmPermission: XContracts1.Bots.Request.Replace.DmPermission? = nil,
        handle: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.ReplaceHeaders, X.UpdateBotResponse> {
        try await self.contract.bots.replace(id: self.id, XContracts1.Bots.Request.Replace(displayName: displayName, dmPermission: dmPermission, handle: handle))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Bots.Reply.DeleteHeaders, X.DeleteBotResponse> { try await self.contract.bots.delete(id: self.id) }
}
