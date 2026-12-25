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

extension X.API.Activity {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: X.API.Activity.Subscriptions.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Activity.Subscriptions.Reply.GetHeaders, X.GetActivitySubscriptionsResponse>
            func create(
                _ request: X.API.Activity.Subscriptions.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Activity.Subscriptions.Reply.CreateHeaders, X.CreateActivitySubscriptionResponse>
            func delete(
                _ query: X.API.Activity.Subscriptions.Request.DeleteQueryQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Activity.Subscriptions.Reply.DeleteQueryHeaders, X.DeleteActivitySubscriptionsByIdsResponse>
            func replace(
                subscriptionId: String,
                _ request: X.API.Activity.Subscriptions.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Activity.Subscriptions.Reply.ReplaceHeaders, X.UpdateActivitySubscriptionResponse>
            func delete(subscriptionId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders, X.DeleteActivitySubscriptionResponse>
        }
    }
}

extension X.API.Activity.Subscriptions: HTTP.Interface {}

extension X.API.Activity.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/activity/subscriptions"
        HTTP.Query.form(X.API.Activity.Subscriptions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Activity.Subscriptions.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetActivitySubscriptionsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Activity.Subscriptions.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetActivitySubscriptionsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Activity.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/activity/subscriptions"
        HTTP.Body.json(X.API.Activity.Subscriptions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Activity.Subscriptions.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateActivitySubscriptionResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Activity.Subscriptions.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateActivitySubscriptionResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Activity.Subscriptions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        HTTP.Query.form(X.API.Activity.Subscriptions.Request.DeleteQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Activity.Subscriptions.Reply.DeleteQueryHeaders>, HTTP.Reply.JSON<X.DeleteActivitySubscriptionsByIdsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Activity.Subscriptions.Reply.DeleteQueryHeaders.self), HTTP.Reply.JSON(X.DeleteActivitySubscriptionsByIdsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Activity.Subscriptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/activity/subscriptions"
        \.subscriptionId
        HTTP.Body.json(X.API.Activity.Subscriptions.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Activity.Subscriptions.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateActivitySubscriptionResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Activity.Subscriptions.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateActivitySubscriptionResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Activity.Subscriptions.DeleteSubscriptionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/activity/subscriptions"
        \.subscriptionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders>, HTTP.Reply.JSON<X.DeleteActivitySubscriptionResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(X.API.Activity.Subscriptions.Reply.DeleteSubscriptionIdHeaders.self), HTTP.Reply.JSON(X.DeleteActivitySubscriptionResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension X.API.Activity.Subscriptions {
    public enum Request {}
}

extension X.API.Activity.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        public var userId: String?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil, userId: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.userId = userId
        }
    }
}

extension X.API.Activity.Subscriptions.Request {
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

extension X.API.Activity.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>

        public init(ids: X.Joined<String>) {
            self.ids = ids
        }
    }
}

extension X.API.Activity.Subscriptions.Request {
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

extension X.API.Activity.Subscriptions {
    public enum Reply {}
}

extension X.API.Activity.Subscriptions.Reply {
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

extension X.API.Activity.Subscriptions.Reply {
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

extension X.API.Activity.Subscriptions.Reply {
    public struct DeleteQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Activity.Subscriptions.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Activity.Subscriptions.Reply {
    public struct DeleteSubscriptionIdHeaders: Hashable, Sendable, HTTP.Header.Record {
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
