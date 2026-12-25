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

extension X.API.Calls.Calendar {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Calendar.Links.Reply.GetHeaders, X.ListCallCalendarsResponse>
        }
    }
}

extension X.API.Calls.Calendar.Links: HTTP.Interface {}

extension X.API.Calls.Calendar.Links.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/calls/calendar/links"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Calendar.Links.Reply.GetHeaders>, HTTP.Reply.JSON<X.ListCallCalendarsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Calendar.Links.Reply.GetHeaders.self), HTTP.Reply.JSON(X.ListCallCalendarsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Calendar.Links {
    public enum Reply {}
}

extension X.API.Calls.Calendar.Links.Reply {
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
