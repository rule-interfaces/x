public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Notes {
    public struct Evaluate: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Notes {
    public var evaluate: X.Path.Notes.Evaluate { .init(contract: contract) }
}

extension X.Path.Notes.Evaluate {
    public func create(noteText: String, postId: String) async throws(X.Failure) -> X.EvaluateCommunityNotesResponse {
        try await self.contract.notes.evaluate.create(XContracts2.Notes.Evaluate.Request.Create(noteText: noteText, postId: postId)).body
    }

    public func createReply(noteText: String, postId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Evaluate.Reply.CreateHeaders, X.EvaluateCommunityNotesResponse> {
        try await self.contract.notes.evaluate.create(XContracts2.Notes.Evaluate.Request.Create(noteText: noteText, postId: postId))
    }
}
