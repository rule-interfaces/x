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

extension XContracts1.Activity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Activity.Subscriptions.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.GetHeaders, X.GetActivitySubscriptionsResponse>
            func create(
                _ request: XContracts1.Activity.Subscriptions.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.CreateHeaders, X.CreateActivitySubscriptionResponse>
            func delete(
                _ query: XContracts1.Activity.Subscriptions.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders, X.DeleteActivitySubscriptionsByIdsResponse>
            func replace(
                subscriptionId: String,
                _ request: XContracts1.Activity.Subscriptions.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders, X.UpdateActivitySubscriptionResponse>
            func delete(
                subscriptionId: String
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders, X.DeleteActivitySubscriptionResponse>
        }
    }
}

extension XContracts1.Activity.Subscriptions: HTTP.Interface {}

extension XContracts1.Activity.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/activity/subscriptions"
        HTTP.Query.form(XContracts1.Activity.Subscriptions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Activity.Subscriptions.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetActivitySubscriptionsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Activity.Subscriptions.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetActivitySubscriptionsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Activity.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/activity/subscriptions"
        HTTP.Body.json(XContracts1.Activity.Subscriptions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Activity.Subscriptions.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateActivitySubscriptionResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Activity.Subscriptions.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateActivitySubscriptionResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Activity.Subscriptions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        HTTP.Query.form(XContracts1.Activity.Subscriptions.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders>, HTTP.Reply.JSON<X.DeleteActivitySubscriptionsByIdsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders.self), HTTP.Reply.JSON(X.DeleteActivitySubscriptionsByIdsResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Activity.Subscriptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/activity/subscriptions"
        \.subscriptionId
        HTTP.Body.json(XContracts1.Activity.Subscriptions.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateActivitySubscriptionResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateActivitySubscriptionResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Activity.Subscriptions.DeleteSubscriptionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        \.subscriptionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders>, HTTP.Reply.JSON<X.DeleteActivitySubscriptionResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders.self), HTTP.Reply.JSON(X.DeleteActivitySubscriptionResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Activity.Subscriptions {
    public enum Request {}
}

extension XContracts1.Activity.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        public var userId: String?

        public init(maxResults: Int32? = nil, paginationToken: String? = nil, userId: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.userId = userId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var filter: X.CreateActivitySubscriptionFilter
        public var expiresAt: String?
        public var tag: String?
        public var webhookId: String?

        public init(eventType: String, filter: X.CreateActivitySubscriptionFilter, expiresAt: String? = nil, tag: String? = nil, webhookId: String? = nil) {
            self.eventType = eventType
            self.filter = filter
            self.expiresAt = expiresAt
            self.tag = tag
            self.webhookId = webhookId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>

        public init(ids: X.Joined<String>) {
            self.ids = ids
        }
    }
}

extension XContracts1.Activity.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var tag: String?
        public var webhookId: String?

        public init(tag: String? = nil, webhookId: String? = nil) {
            self.tag = tag
            self.webhookId = webhookId
        }
    }
}

extension XContracts1.Activity.Subscriptions {
    public enum Reply {}
}

extension XContracts1.Activity.Subscriptions.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Reply {
    public struct DeleteQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Reply {
    public struct DeleteSubscriptionIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Activity.Subscriptions.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Activity.Subscriptions.Reply.GetHeaders {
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

extension XContracts1.Activity.Subscriptions.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Activity.Subscriptions.Reply.CreateHeaders {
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

extension XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Activity.Subscriptions.Reply.DeleteQueryHeaders {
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

extension XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Activity.Subscriptions.Reply.ReplaceHeaders {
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

extension XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders {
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
