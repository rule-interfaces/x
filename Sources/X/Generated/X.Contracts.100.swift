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

extension X.API.Sources {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StreamKey: StreamKey.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Sources.StreamKey.Reply.GetHeaders, X.GetSourceStreamKeyResponse>
        }
    }
}

extension X.API.Sources.StreamKey: HTTP.Interface {}

extension X.API.Sources.StreamKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/sources"
        \.id
        "stream_key"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Sources.StreamKey.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetSourceStreamKeyResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Sources.StreamKey.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetSourceStreamKeyResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Sources.StreamKey {
    public enum Reply {}
}

extension X.API.Sources.StreamKey.Reply {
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
