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

extension X.API.Trends.By {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Woeid: Woeid.Interface, Sendable {
        public protocol Interface {
            func get(woeid: Int64, _ query: X.API.Trends.By.Woeid.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Trends.By.Woeid.Reply.GetHeaders, X.GetTrendsByWoeidResponse>
        }
    }
}

extension X.API.Trends.By.Woeid: HTTP.Interface {}

extension X.API.Trends.By.Woeid.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/trends/by/woeid"
        \.woeid
        HTTP.Query.form(X.API.Trends.By.Woeid.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Trends.By.Woeid.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetTrendsByWoeidResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Trends.By.Woeid.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetTrendsByWoeidResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Trends.By.Woeid {
    public enum Request {}
}

extension X.API.Trends.By.Woeid.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxTrends: Int64?
        @Named("trend.fields")
        public var trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>?

        public init(maxTrends: Int64? = nil, trendFields: X.Joined<X.API.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil) {
            self.maxTrends = maxTrends
            self.trendFields = trendFields
        }
    }
}

extension X.API.Trends.By.Woeid {
    public enum Reply {}
}

extension X.API.Trends.By.Woeid.Reply {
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

extension X.API.Trends.By.Woeid.Request.GetQuery {
    public enum TrendFields: String, Hashable, Sendable, Form.Coded {
        case trendName = "trend_name"
        case tweetCount = "tweet_count"
    }
}
