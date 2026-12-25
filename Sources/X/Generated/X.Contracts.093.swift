import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Notes.Search {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotesWritten: NotesWritten.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: X.API.Notes.Search.NotesWritten.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Search.NotesWritten.Reply.GetHeaders, X.SearchCommunityNotesWrittenResponse>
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

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Notes.Search.NotesWritten.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchCommunityNotesWrittenResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Notes.Search.NotesWritten.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchCommunityNotesWrittenResponse.coder)), or: X.Failure.refusal)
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

extension X.API.Notes.Search.NotesWritten {
    public enum Reply {}
}

extension X.API.Notes.Search.NotesWritten.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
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
