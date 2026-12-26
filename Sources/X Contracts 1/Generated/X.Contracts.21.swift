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

extension XContracts1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func replace(
                id: String,
                _ request: XContracts1.Broadcasts.State.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.State.Reply.ReplaceHeaders, X.UpdateBroadcastStateResponse>
        }
    }
}

extension XContracts1.Broadcasts.State: HTTP.Interface {}

extension XContracts1.Broadcasts.State.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        "state"
        HTTP.Body.json(XContracts1.Broadcasts.State.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.State.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateBroadcastStateResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.State.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateBroadcastStateResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.State {
    public enum Request {}
}

extension XContracts1.Broadcasts.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var chatOption: Int64?
        public var locale: String?
        public var shouldNotTweet: Bool?
        public var title: String?

        public init(state: String, chatOption: Int64? = nil, locale: String? = nil, shouldNotTweet: Bool? = nil, title: String? = nil) {
            self.state = state
            self.chatOption = chatOption
            self.locale = locale
            self.shouldNotTweet = shouldNotTweet
            self.title = title
        }
    }
}

extension XContracts1.Broadcasts.State {
    public enum Reply {}
}

extension XContracts1.Broadcasts.State.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.State.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.State.Reply.ReplaceHeaders {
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
