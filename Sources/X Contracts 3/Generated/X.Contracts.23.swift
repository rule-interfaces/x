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
public import X_Types
public import X_Types_1

extension XContracts3.Tweets.Search.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var counts: XContracts3.Tweets.Search.Stream.Rules.Counts { get }
            func get(
                _ query: XContracts3.Tweets.Search.Stream.Rules.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Stream.Rules.Reply.GetHeaders, X.GetRulesResponse>
            func create(
                _ query: XContracts3.Tweets.Search.Stream.Rules.Request.CreateQuery,
                _ request: XContracts3.Tweets.Search.Stream.Rules.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Search.Stream.Rules.Reply.CreateHeaders, X.UpdateRulesResponse>
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules: HTTP.Interface {}

extension XContracts3.Tweets.Search.Stream.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/search/stream/rules"
        HTTP.Query.form(XContracts3.Tweets.Search.Stream.Rules.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Search.Stream.Rules.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetRulesResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Search.Stream.Rules.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetRulesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets/search/stream/rules"
        HTTP.Query.form(XContracts3.Tweets.Search.Stream.Rules.Request.CreateQuery.self)
        HTTP.Body.json(XContracts3.Tweets.Search.Stream.Rules.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Search.Stream.Rules.Reply.CreateHeaders>, HTTP.Reply.JSON<X.UpdateRulesResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Search.Stream.Rules.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.UpdateRulesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Search.Stream.Rules {
    public enum Request {}
}

extension XContracts3.Tweets.Search.Stream.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>?
        public var maxResults: Int32?
        public var paginationToken: String?

        public init(ids: X.Joined<String>? = nil, maxResults: Int32? = nil, paginationToken: String? = nil) {
            self.ids = ids
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var deleteAll: Bool?

        public init(dryRun: Bool? = nil, deleteAll: Bool? = nil) {
            self.dryRun = dryRun
            self.deleteAll = deleteAll
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var add: [X.UpdateRulesAdd]?
        public var delete: X.UpdateRulesDelete?

        public init(add: [X.UpdateRulesAdd]? = nil, delete: X.UpdateRulesDelete? = nil) {
            self.add = add
            self.delete = delete
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules {
    public enum Reply {}
}

extension XContracts3.Tweets.Search.Stream.Rules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Search.Stream.Rules.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Search.Stream.Rules.Reply.GetHeaders {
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

extension XContracts3.Tweets.Search.Stream.Rules.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Search.Stream.Rules.Reply.CreateHeaders {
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
