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

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct News: News.Interface, Sendable {
        public protocol Interface {
            var search: XContracts2.News.Search { get }
            func get(id: String, _ query: XContracts2.News.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.News.Reply.GetHeaders, X.GetNewsResponse>
        }
    }
}

extension XContracts2.News: HTTP.Interface {}

extension XContracts2.News.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/news"
        \.id
        HTTP.Query.form(XContracts2.News.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.News.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetNewsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.News.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetNewsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.News {
    public enum Request {}
}

extension XContracts2.News.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("news.fields")
        public var newsFields: X.Joined<String>?

        public init(newsFields: X.Joined<String>? = nil) {
            self.newsFields = newsFields
        }
    }
}

extension XContracts2.News {
    public enum Reply {}
}

extension XContracts2.News.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.News.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.News.Reply.GetHeaders {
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
