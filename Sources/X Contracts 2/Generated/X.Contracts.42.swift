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
public import X_Types
public import X_Types_1

extension XContracts2.Notes.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotesWritten: NotesWritten.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts2.Notes.Search.NotesWritten.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders, X.SearchCommunityNotesWrittenResponse>
        }
    }
}

extension XContracts2.Notes.Search.NotesWritten: HTTP.Interface {}

extension XContracts2.Notes.Search.NotesWritten.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/notes/search/notes_written"
        HTTP.Query.form(XContracts2.Notes.Search.NotesWritten.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchCommunityNotesWrittenResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchCommunityNotesWrittenResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Notes.Search.NotesWritten {
    public enum Request {}
}

extension XContracts2.Notes.Search.NotesWritten.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var testMode: Bool
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("note.fields")
        public var noteFields: X.Joined<XContracts2.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>?

        public init(testMode: Bool, maxResults: Int32? = nil, paginationToken: String? = nil, noteFields: X.Joined<XContracts2.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil) {
            self.testMode = testMode
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.noteFields = noteFields
        }
    }
}

extension XContracts2.Notes.Search.NotesWritten {
    public enum Reply {}
}

extension XContracts2.Notes.Search.NotesWritten.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Notes.Search.NotesWritten.Request.GetQuery.NoteFields {
    public var description: String { rawValue }
}

extension XContracts2.Notes.Search.NotesWritten.Request.GetQuery {
    public enum NoteFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case info
        case scoringStatus = "scoring_status"
        case status
        case testResult = "test_result"
    }
}

extension XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Notes.Search.NotesWritten.Reply.GetHeaders {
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
