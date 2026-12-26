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

extension XContracts2.Trends.By {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Woeid: Woeid.Interface, Sendable {
        public protocol Interface {
            func get(
                woeid: Int32,
                _ query: XContracts2.Trends.By.Woeid.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Trends.By.Woeid.Reply.GetHeaders, X.GetTrendsByWoeidResponse>
        }
    }
}

extension XContracts2.Trends.By.Woeid: HTTP.Interface {}

extension XContracts2.Trends.By.Woeid.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/trends/by/woeid"
        \.woeid
        HTTP.Query.form(XContracts2.Trends.By.Woeid.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Trends.By.Woeid.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetTrendsByWoeidResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Trends.By.Woeid.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetTrendsByWoeidResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Trends.By.Woeid {
    public enum Request {}
}

extension XContracts2.Trends.By.Woeid.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxTrends: Int32?
        @Named("trend.fields")
        public var trendFields: X.Joined<XContracts2.Trends.By.Woeid.Request.GetQuery.TrendFields>?

        public init(maxTrends: Int32? = nil, trendFields: X.Joined<XContracts2.Trends.By.Woeid.Request.GetQuery.TrendFields>? = nil) {
            self.maxTrends = maxTrends
            self.trendFields = trendFields
        }
    }
}

extension XContracts2.Trends.By.Woeid {
    public enum Reply {}
}

extension XContracts2.Trends.By.Woeid.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Trends.By.Woeid.Request.GetQuery.TrendFields {
    public var description: String { rawValue }
}

extension XContracts2.Trends.By.Woeid.Request.GetQuery {
    public enum TrendFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case trendName = "trend_name"
        case tweetCount = "tweet_count"
    }
}

extension XContracts2.Trends.By.Woeid.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Trends.By.Woeid.Reply.GetHeaders {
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
