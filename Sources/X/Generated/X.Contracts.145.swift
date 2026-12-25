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

extension X.API.Usage {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tweets: Tweets.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Usage.Tweets.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Usage.Tweets.Reply.GetHeaders, X.GetUsageResponse>
        }
    }
}

extension X.API.Usage.Tweets: HTTP.Interface {}

extension X.API.Usage.Tweets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/usage/tweets"
        HTTP.Query.form(X.API.Usage.Tweets.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Usage.Tweets.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetUsageResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Usage.Tweets.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetUsageResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Usage.Tweets {
    public enum Request {}
}

extension X.API.Usage.Tweets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var days: Int64?
        @Named("usage.fields")
        public var usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>?

        public init(days: Int64? = nil, usageFields: X.Joined<X.API.Usage.Tweets.Request.GetQuery.UsageFields>? = nil) {
            self.days = days
            self.usageFields = usageFields
        }
    }
}

extension X.API.Usage.Tweets {
    public enum Reply {}
}

extension X.API.Usage.Tweets.Reply {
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

extension X.API.Usage.Tweets.Request.GetQuery {
    public enum UsageFields: String, Hashable, Sendable, Form.Coded {
        case capResetDay = "cap_reset_day"
        case dailyClientAppUsage = "daily_client_app_usage"
        case dailyProjectUsage = "daily_project_usage"
        case projectCap = "project_cap"
        case projectId = "project_id"
        case projectUsage = "project_usage"
    }
}
