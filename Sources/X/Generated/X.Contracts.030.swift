public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts {
    public func callAsFunction(_ id: String) -> X.Path.Broadcasts.Item { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Item {
    public func get(broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetIdQuery.BroadcastFields>? = nil) async throws(X.Failure) -> X.GetBroadcastResponse {
        try await self.contract.broadcasts.get(id: self.id, XContracts1.Broadcasts.Request.GetIdQuery(broadcastFields: broadcastFields)).body
    }

    public func replace(chatOption: Int64? = nil, liveCategoryId: String? = nil, title: String? = nil) async throws(X.Failure) -> X.UpdateBroadcastResponse {
        try await self.contract.broadcasts.replace(id: self.id, XContracts1.Broadcasts.Request.Replace(chatOption: chatOption, liveCategoryId: liveCategoryId, title: title)).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteBroadcastResponse { try await self.contract.broadcasts.delete(id: self.id).body }

    public func getReply(
        broadcastFields: X.Joined<XContracts1.Broadcasts.Request.GetIdQuery.BroadcastFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.GetIdHeaders, X.GetBroadcastResponse> {
        try await self.contract.broadcasts.get(id: self.id, XContracts1.Broadcasts.Request.GetIdQuery(broadcastFields: broadcastFields))
    }

    public func replaceReply(
        chatOption: Int64? = nil,
        liveCategoryId: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.ReplaceHeaders, X.UpdateBroadcastResponse> {
        try await self.contract.broadcasts.replace(id: self.id, XContracts1.Broadcasts.Request.Replace(chatOption: chatOption, liveCategoryId: liveCategoryId, title: title))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Reply.DeleteHeaders, X.DeleteBroadcastResponse> {
        try await self.contract.broadcasts.delete(id: self.id)
    }
}
