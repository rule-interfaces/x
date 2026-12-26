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
public import X_Types
public import X_Types_1

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            var evaluate: XContracts2.Notes.Evaluate { get }
            var quota: XContracts2.Notes.Quota { get }
            var search: XContracts2.Notes.Search { get }
            func create(_ request: XContracts2.Notes.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Reply.CreateHeaders, X.CreateCommunityNotesResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Reply.DeleteHeaders, X.DeleteCommunityNotesResponse>
        }
    }
}

extension XContracts2.Notes: HTTP.Interface {}

extension XContracts2.Notes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/notes"
        HTTP.Body.json(XContracts2.Notes.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Notes.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateCommunityNotesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Notes.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateCommunityNotesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Notes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/notes"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Notes.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteCommunityNotesResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Notes.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteCommunityNotesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Notes {
    public enum Request {}
}

extension XContracts2.Notes.Request {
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

extension XContracts2.Notes {
    public enum Reply {}
}

extension XContracts2.Notes.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Notes.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Notes.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Notes.Reply.CreateHeaders {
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

extension XContracts2.Notes.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Notes.Reply.DeleteHeaders {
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
