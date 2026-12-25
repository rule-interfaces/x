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

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Broadcasts: Broadcasts.Interface, Sendable {
        public protocol Interface {
            var state: X.API.Users.Broadcasts.State { get }
            func get(
                id: String,
                _ query: X.API.Users.Broadcasts.Request.GetIdQueryQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.GetIdQueryHeaders, X.ListUserBroadcastsResponse>
            func create(
                id: String,
                _ request: X.API.Users.Broadcasts.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.CreateHeaders, X.CreateUserBroadcastResponse>
            func get(id: String, broadcastId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.GetIdBroadcastIdHeaders, X.GetUserBroadcastResponse>
            func delete(id: String, broadcastId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.DeleteHeaders, X.DeleteUserBroadcastResponse>
        }
    }
}

extension X.API.Users.Broadcasts: HTTP.Interface {}

extension X.API.Users.Broadcasts.GetIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "broadcasts"
        HTTP.Query.form(X.API.Users.Broadcasts.Request.GetIdQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Broadcasts.Reply.GetIdQueryHeaders>, HTTP.Reply.JSON<X.ListUserBroadcastsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Broadcasts.Reply.GetIdQueryHeaders.self), HTTP.Reply.JSON(X.ListUserBroadcastsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.Broadcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "broadcasts"
        HTTP.Body.json(X.API.Users.Broadcasts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Broadcasts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateUserBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Broadcasts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateUserBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.Broadcasts.GetIdBroadcastId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "broadcasts"
        \.broadcastId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Broadcasts.Reply.GetIdBroadcastIdHeaders>, HTTP.Reply.JSON<X.GetUserBroadcastResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Broadcasts.Reply.GetIdBroadcastIdHeaders.self), HTTP.Reply.JSON(X.GetUserBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.Broadcasts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "broadcasts"
        \.broadcastId
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Users.Broadcasts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteUserBroadcastResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Users.Broadcasts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteUserBroadcastResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Users.Broadcasts {
    public enum Request {}
}

extension X.API.Users.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var paginationToken: String?

        public init(paginationToken: String? = nil) {
            self.paginationToken = paginationToken
        }
    }
}

extension X.API.Users.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sourceId: String
        public var isLowLatency: X.API.Users.Broadcasts.Request.Create.IsLowLatency?
        public var region: String?

        public init(sourceId: String, isLowLatency: X.API.Users.Broadcasts.Request.Create.IsLowLatency? = nil, region: String? = nil) {
            self.sourceId = sourceId
            self.isLowLatency = isLowLatency
            self.region = region
        }
    }
}

extension X.API.Users.Broadcasts {
    public enum Reply {}
}

extension X.API.Users.Broadcasts.Reply {
    public struct GetIdQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Users.Broadcasts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Users.Broadcasts.Reply {
    public struct GetIdBroadcastIdHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Users.Broadcasts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Users.Broadcasts.Request.Create {
    public enum IsLowLatency: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
