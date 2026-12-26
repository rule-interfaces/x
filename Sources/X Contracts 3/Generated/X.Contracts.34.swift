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
    public struct Tweets: Tweets.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts3.Usage.Tweets.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Usage.Tweets.Reply.GetHeaders, X.GetUsageResponse>
        }
    }
}

extension XContracts3.Usage.Tweets: HTTP.Interface {}

extension XContracts3.Usage.Tweets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/usage/tweets"
        HTTP.Query.form(XContracts3.Usage.Tweets.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Usage.Tweets.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsageResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Usage.Tweets.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsageResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Usage.Tweets {
    public enum Request {}
}

extension XContracts3.Usage.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var days: Int32?
        @Named("usage.fields")
        public var usageFields: X.Joined<XContracts3.Usage.Tweets.Request.GetQuery.UsageFields>?

        public init(days: Int32? = nil, usageFields: X.Joined<XContracts3.Usage.Tweets.Request.GetQuery.UsageFields>? = nil) {
            self.days = days
            self.usageFields = usageFields
        }
    }
}

extension XContracts3.Usage.Tweets {
    public enum Reply {}
}

extension XContracts3.Usage.Tweets.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Usage.Tweets.Request.GetQuery.UsageFields {
    public var description: String { rawValue }
}

extension XContracts3.Usage.Tweets.Request.GetQuery {
    public enum UsageFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case capResetDay = "cap_reset_day"
        case dailyClientAppUsage = "daily_client_app_usage"
        case dailyProjectUsage = "daily_project_usage"
        case projectCap = "project_cap"
        case projectId = "project_id"
        case projectUsage = "project_usage"
    }
}

extension XContracts3.Usage.Tweets.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Usage.Tweets.Reply.GetHeaders {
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
