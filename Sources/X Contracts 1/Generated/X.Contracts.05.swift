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
public import X_Types
public import X_Types_1

extension XContracts1.AccountActivity.Webhooks.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var list: XContracts1.AccountActivity.Webhooks.Subscriptions.All.List { get }
            func get(
                webhookId: String
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders, X.ValidateAccountActivitySubscriptionResponse>
            func create(
                webhookId: String,
                _ request: JSON
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders, X.CreateAccountActivitySubscriptionResponse>
            func delete(
                webhookId: String,
                userId: String
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders, X.DeleteAccountActivitySubscriptionResponse>
        }
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All: HTTP.Interface {}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions/all"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders>,
                HTTP.Reply.JSON<X.ValidateAccountActivitySubscriptionResponse.Codec>
            >,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders.self), HTTP.Reply.JSON(X.ValidateAccountActivitySubscriptionResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions/all"
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders>,
                HTTP.Reply.JSON<X.CreateAccountActivitySubscriptionResponse.Codec>
            >,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateAccountActivitySubscriptionResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions"
        \.userId
        "all"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<X.DeleteAccountActivitySubscriptionResponse.Codec>
            >,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteAccountActivitySubscriptionResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All {
    public enum Reply {}
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.GetHeaders {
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

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.CreateHeaders {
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

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions.All.Reply.DeleteHeaders {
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
