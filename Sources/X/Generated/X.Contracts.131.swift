public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Notes.Search {
    public struct NotesWritten: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Notes.Search {
    public var notesWritten: X.Path.Notes.Search.NotesWritten { .init(contract: contract) }
}

extension X.Path.Notes.Search.NotesWritten {
    public func get(
        testMode: Bool,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        noteFields: X.Joined<XContracts2.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil
    ) async throws(X.Failure) -> X.SearchCommunityNotesWrittenResponse {
        try await self.contract.notes.search.notesWritten.get(
            XContracts2.Notes.Search.NotesWritten.Request.GetQuery(testMode: testMode, maxResults: maxResults, paginationToken: paginationToken, noteFields: noteFields)
        ).body
    }

    public func getReply(
        testMode: Bool,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        noteFields: X.Joined<XContracts2.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders, X.SearchCommunityNotesWrittenResponse> {
        try await self.contract.notes.search.notesWritten.get(
            XContracts2.Notes.Search.NotesWritten.Request.GetQuery(testMode: testMode, maxResults: maxResults, paginationToken: paginationToken, noteFields: noteFields)
        )
    }
}
