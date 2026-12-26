public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Posts.Drafts {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Posts.Drafts {
    public func callAsFunction(_ id: String) -> X.Path.Posts.Drafts.Item { .init(contract: contract, id: id) }
}

extension X.Path.Posts.Drafts.Item {
    public func delete() async throws(X.Failure) -> X.DeletePostDraftResponse { try await self.contract.posts.drafts.delete(id: self.id).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.DeleteHeaders, X.DeletePostDraftResponse> {
        try await self.contract.posts.drafts.delete(id: self.id)
    }
}
