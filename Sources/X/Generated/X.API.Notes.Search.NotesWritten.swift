import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Notes.Search {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotesWritten: NotesWritten.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Notes.Search.NotesWritten.Request.GetQuery) async throws(X.Failure) -> X.SearchCommunityNotesWrittenResponse
        }
    }
}

extension X.API.Notes.Search.NotesWritten: HTTP.Interface {}

extension X.API.Notes.Search.NotesWritten.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/notes/search/notes_written"
        HTTP.Query.form(X.API.Notes.Search.NotesWritten.Request.GetQuery.self)
    }
}

extension X.API.Notes.Search.NotesWritten {
    public enum Request {}
}

extension X.API.Notes.Search.NotesWritten.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var testMode: Bool
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("note.fields")
        public var noteFields: X.Joined<X.API.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>?

        public init(testMode: Bool, maxResults: Int64? = nil, paginationToken: String? = nil, noteFields: X.Joined<X.API.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil) {
            self.testMode = testMode
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.noteFields = noteFields
        }
    }
}

extension X.API.Notes.Search.NotesWritten.Request.GetQuery {
    public enum NoteFields: String, Hashable, Sendable, Form.Coded {
        case id
        case info
        case scoringStatus = "scoring_status"
        case status
        case testResult = "test_result"
    }
}
