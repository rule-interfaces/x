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

extension XContracts3.Tweets.Search.Stream.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts3.Tweets.Search.Stream.Rules.Counts.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders, X.GetRuleCountsResponse>
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts: HTTP.Interface {}

extension XContracts3.Tweets.Search.Stream.Rules.Counts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/search/stream/rules/counts"
        HTTP.Query.form(XContracts3.Tweets.Search.Stream.Rules.Counts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetRuleCountsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetRuleCountsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts {
    public enum Request {}
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("rules_count.fields")
        public var rulesCountFields: String?

        public init(rulesCountFields: String? = nil) {
            self.rulesCountFields = rulesCountFields
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts {
    public enum Reply {}
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders {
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
