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
public import JSON
public import JSON_Macros

extension X.API.Notes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Notes.Evaluate.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Evaluate.Reply.CreateHeaders, X.EvaluateCommunityNotesResponse>
        }
    }
}

extension X.API.Notes.Evaluate: HTTP.Interface {}

extension X.API.Notes.Evaluate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/notes/evaluate"
        HTTP.Body.json(X.API.Notes.Evaluate.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Notes.Evaluate.Reply.CreateHeaders>, HTTP.Reply.JSON<X.EvaluateCommunityNotesResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Notes.Evaluate.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.EvaluateCommunityNotesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Notes.Evaluate {
    public enum Request {}
}

extension X.API.Notes.Evaluate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var noteText: String
        public var postId: String

        public init(noteText: String, postId: String) {
            self.noteText = noteText
            self.postId = postId
        }
    }
}

extension X.API.Notes.Evaluate {
    public enum Reply {}
}

extension X.API.Notes.Evaluate.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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
