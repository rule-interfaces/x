public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Notes {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Notes {
    public func callAsFunction(_ id: String) -> X.Path.Notes.Item { .init(contract: contract, id: id) }
}

extension X.Path.Notes.Item {
    public func delete() async throws(X.Failure) -> X.DeleteCommunityNotesResponse { try await self.contract.notes.delete(id: self.id).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Reply.DeleteHeaders, X.DeleteCommunityNotesResponse> {
        try await self.contract.notes.delete(id: self.id)
    }
}
