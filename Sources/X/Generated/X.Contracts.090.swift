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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct News: News.Interface, Sendable {
        public protocol Interface {
            var search: X.API.News.Search { get }
            func get(id: String, _ query: X.API.News.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.News.Reply.GetHeaders, X.GetNewsResponse>
        }
    }
}

extension X.API.News: HTTP.Interface {}

extension X.API.News.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/news"
        \.id
        HTTP.Query.form(X.API.News.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.News.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetNewsResponse.Codec>>, X.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.News.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetNewsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.News {
    public enum Request {}
}

extension X.API.News.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("news.fields")
        public var newsFields: X.Joined<String>?

        public init(newsFields: X.Joined<String>? = nil) {
            self.newsFields = newsFields
        }
    }
}

extension X.API.News {
    public enum Reply {}
}

extension X.API.News.Reply {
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
