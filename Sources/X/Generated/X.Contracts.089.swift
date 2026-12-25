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

extension X.API.News {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.News.Search.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.News.Search.Reply.GetHeaders, X.SearchNewsResponse>
        }
    }
}

extension X.API.News.Search: HTTP.Interface {}

extension X.API.News.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/news/search"
        HTTP.Query.form(X.API.News.Search.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.News.Search.Reply.GetHeaders>, HTTP.Reply.JSON<X.SearchNewsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.News.Search.Reply.GetHeaders.self), HTTP.Reply.JSON(X.SearchNewsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.News.Search {
    public enum Request {}
}

extension X.API.News.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var maxResults: Int64?
        public var maxAgeHours: Int64?
        @Named("news.fields")
        public var newsFields: X.Joined<String>?

        public init(query: String, maxResults: Int64? = nil, maxAgeHours: Int64? = nil, newsFields: X.Joined<String>? = nil) {
            self.query = query
            self.maxResults = maxResults
            self.maxAgeHours = maxAgeHours
            self.newsFields = newsFields
        }
    }
}

extension X.API.News.Search {
    public enum Reply {}
}

extension X.API.News.Search.Reply {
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
