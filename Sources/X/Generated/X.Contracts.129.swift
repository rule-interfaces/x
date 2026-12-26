public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Notes {
    public struct Quota: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Notes {
    public var quota: X.Path.Notes.Quota { .init(contract: contract) }
}

extension X.Path.Notes.Quota {
    public func get() async throws(X.Failure) -> X.GetCommunityNotesQuotaResponse { try await self.contract.notes.quota.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Quota.Reply.GetHeaders, X.GetCommunityNotesQuotaResponse> { try await self.contract.notes.quota.get() }
}
