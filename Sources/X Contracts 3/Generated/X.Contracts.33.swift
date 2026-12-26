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

extension XContracts3.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Usage.Credits.Reply.GetHeaders, X.GetUsageCreditsResponse>
        }
    }
}

extension XContracts3.Usage.Credits: HTTP.Interface {}

extension XContracts3.Usage.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/usage/credits"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Usage.Credits.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsageCreditsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Usage.Credits.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsageCreditsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Usage.Credits {
    public enum Reply {}
}

extension XContracts3.Usage.Credits.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Usage.Credits.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Usage.Credits.Reply.GetHeaders {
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
