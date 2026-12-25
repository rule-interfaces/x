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

extension X.API.Calls.Calendar {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Calls.Calendar.Link.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Calendar.Link.Reply.CreateHeaders, X.LinkCallCalendarResponse>
            func delete(
                _ query: X.API.Calls.Calendar.Link.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Calls.Calendar.Link.Reply.DeleteHeaders, X.UnlinkCallCalendarResponse>
        }
    }
}

extension X.API.Calls.Calendar.Link: HTTP.Interface {}

extension X.API.Calls.Calendar.Link.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls/calendar/link"
        HTTP.Body.json(X.API.Calls.Calendar.Link.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Calendar.Link.Reply.CreateHeaders>, HTTP.Reply.JSON<X.LinkCallCalendarResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Calendar.Link.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.LinkCallCalendarResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Calendar.Link.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/calls/calendar/link"
        HTTP.Query.form(X.API.Calls.Calendar.Link.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Calls.Calendar.Link.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.UnlinkCallCalendarResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Calls.Calendar.Link.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.UnlinkCallCalendarResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Calls.Calendar.Link {
    public enum Request {}
}

extension X.API.Calls.Calendar.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: X.API.Calls.Calendar.Link.Request.Create.Provider

        public init(provider: X.API.Calls.Calendar.Link.Request.Create.Provider) {
            self.provider = provider
        }
    }
}

extension X.API.Calls.Calendar.Link.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var provider: X.API.Calls.Calendar.Link.Request.DeleteQuery.Provider
        public var linkId: String?

        public init(provider: X.API.Calls.Calendar.Link.Request.DeleteQuery.Provider, linkId: String? = nil) {
            self.provider = provider
            self.linkId = linkId
        }
    }
}

extension X.API.Calls.Calendar.Link {
    public enum Reply {}
}

extension X.API.Calls.Calendar.Link.Reply {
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

extension X.API.Calls.Calendar.Link.Reply {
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

extension X.API.Calls.Calendar.Link.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case google
        case outlook
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "google": .google
                case "outlook": .outlook
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .google: "google"
            case .outlook: "outlook"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Calls.Calendar.Link.Request.DeleteQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded {
        case google
        case outlook
    }
}
