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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            var evaluate: X.API.Notes.Evaluate { get }
            var quota: X.API.Notes.Quota { get }
            var search: X.API.Notes.Search { get }
            func create(_ request: X.API.Notes.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Reply.CreateHeaders, X.CreateCommunityNotesResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Reply.DeleteHeaders, X.DeleteCommunityNotesResponse>
        }
    }
}

extension X.API.Notes: HTTP.Interface {}

extension X.API.Notes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/notes"
        HTTP.Body.json(X.API.Notes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Notes.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateCommunityNotesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Notes.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateCommunityNotesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Notes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/notes"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Notes.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteCommunityNotesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Notes.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteCommunityNotesResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Notes {
    public enum Request {}
}

extension X.API.Notes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var info: X.CreateCommunityNotesInfo
        public var postId: String
        public var testMode: Bool

        public init(info: X.CreateCommunityNotesInfo, postId: String, testMode: Bool) {
            self.info = info
            self.postId = postId
            self.testMode = testMode
        }
    }
}

extension X.API.Notes {
    public enum Reply {}
}

extension X.API.Notes.Reply {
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

extension X.API.Notes.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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
