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

extension XContracts4.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replay: Replay.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XContracts4.Webhooks.Replay.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts4.Webhooks.Replay.Reply.CreateHeaders, X.CreateWebhookReplayJobResponse>
        }
    }
}

extension XContracts4.Webhooks.Replay: HTTP.Interface {}

extension XContracts4.Webhooks.Replay.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/webhooks/replay"
        HTTP.Body.json(XContracts4.Webhooks.Replay.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts4.Webhooks.Replay.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateWebhookReplayJobResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts4.Webhooks.Replay.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateWebhookReplayJobResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts4.Webhooks.Replay {
    public enum Request {}
}

extension XContracts4.Webhooks.Replay.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fromDate: String
        public var toDate: String
        public var webhookId: String

        public init(fromDate: String, toDate: String, webhookId: String) {
            self.fromDate = fromDate
            self.toDate = toDate
            self.webhookId = webhookId
        }
    }
}

extension XContracts4.Webhooks.Replay {
    public enum Reply {}
}

extension XContracts4.Webhooks.Replay.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts4.Webhooks.Replay.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts4.Webhooks.Replay.Reply.CreateHeaders {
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
