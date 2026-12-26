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

extension XContracts2.News {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts2.News.Search.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.News.Search.Reply.GetHeaders, X.SearchNewsResponse>
        }
    }
}

extension XContracts2.News.Search: HTTP.Interface {}

extension XContracts2.News.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/news/search"
        HTTP.Query.form(XContracts2.News.Search.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.News.Search.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchNewsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.News.Search.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchNewsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.News.Search {
    public enum Request {}
}

extension XContracts2.News.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var maxResults: Int32?
        public var maxAgeHours: Int32?
        @Named("news.fields")
        public var newsFields: X.Joined<String>?

        public init(query: String, maxResults: Int32? = nil, maxAgeHours: Int32? = nil, newsFields: X.Joined<String>? = nil) {
            self.query = query
            self.maxResults = maxResults
            self.maxAgeHours = maxAgeHours
            self.newsFields = newsFields
        }
    }
}

extension XContracts2.News.Search {
    public enum Reply {}
}

extension XContracts2.News.Search.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.News.Search.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.News.Search.Reply.GetHeaders {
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
