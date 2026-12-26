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

extension XContracts1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cohosts: Cohosts.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts1.Broadcasts.Cohosts.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.GetHeaders, X.GetBroadcastCohostsResponse>
            func create(
                id: String,
                _ request: XContracts1.Broadcasts.Cohosts.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders, X.InviteBroadcastCohostResponse>
            func replace(
                id: String,
                userId: String,
                _ request: XContracts1.Broadcasts.Cohosts.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders, X.UpdateBroadcastCohostResponse>
            func delete(id: String, userId: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders, X.RemoveBroadcastCohostResponse>
        }
    }
}

extension XContracts1.Broadcasts.Cohosts: HTTP.Interface {}

extension XContracts1.Broadcasts.Cohosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        "cohosts"
        HTTP.Query.form(XContracts1.Broadcasts.Cohosts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Cohosts.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetBroadcastCohostsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Cohosts.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetBroadcastCohostsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Cohosts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "cohosts"
        HTTP.Body.json(XContracts1.Broadcasts.Cohosts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.InviteBroadcastCohostResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.InviteBroadcastCohostResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Cohosts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        "cohosts"
        \.userId
        HTTP.Body.json(XContracts1.Broadcasts.Cohosts.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateBroadcastCohostResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateBroadcastCohostResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Cohosts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
        "cohosts"
        \.userId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.RemoveBroadcastCohostResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.RemoveBroadcastCohostResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Broadcasts.Cohosts {
    public enum Request {}
}

extension XContracts1.Broadcasts.Cohosts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("broadcast_cohost.fields")
        public var broadcastCohostFields: X.Joined<XContracts1.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>?

        public init(broadcastCohostFields: X.Joined<XContracts1.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>? = nil) {
            self.broadcastCohostFields = broadcastCohostFields
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var onAir: Bool

        public init(onAir: Bool) {
            self.onAir = onAir
        }
    }
}

extension XContracts1.Broadcasts.Cohosts {
    public enum Reply {}
}

extension XContracts1.Broadcasts.Cohosts.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields {
    public var description: String { rawValue }
}

extension XContracts1.Broadcasts.Cohosts.Request.GetQuery {
    public enum BroadcastCohostFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case onAir = "on_air"
        case state
        case userId = "user_id"
    }
}

extension XContracts1.Broadcasts.Cohosts.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Cohosts.Reply.GetHeaders {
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

extension XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Cohosts.Reply.CreateHeaders {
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

extension XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Cohosts.Reply.ReplaceHeaders {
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

extension XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Broadcasts.Cohosts.Reply.DeleteHeaders {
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
