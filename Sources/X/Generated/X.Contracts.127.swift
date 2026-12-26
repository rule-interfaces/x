public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Notes: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var notes: X.Path.Notes { .init(contract: contract) }
}

extension X.Path.Notes {
    public func create(info: X.CreateCommunityNotesInfo, postId: String, testMode: Bool) async throws(X.Failure) -> X.CreateCommunityNotesResponse {
        try await self.contract.notes.create(XContracts2.Notes.Request.Create(info: info, postId: postId, testMode: testMode)).body
    }

    public func createReply(
        info: X.CreateCommunityNotesInfo,
        postId: String,
        testMode: Bool
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Reply.CreateHeaders, X.CreateCommunityNotesResponse> {
        try await self.contract.notes.create(XContracts2.Notes.Request.Create(info: info, postId: postId, testMode: testMode))
    }
}
