import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var replay: X.API.Webhooks.Replay { get }
            func get(_ query: X.API.Webhooks.Request.GetQuery) async throws(X.Failure) -> X.GetWebhooksResponse
            func create(_ request: X.API.Webhooks.Request.Create) async throws(X.Failure) -> X.CreateWebhooksResponse
            func replace(webhookId: String) async throws(X.Failure) -> X.ValidateWebhooksResponse
            func delete(webhookId: String) async throws(X.Failure) -> X.DeleteWebhooksResponse
        }
    }
}

extension X.API.Webhooks: HTTP.Interface {}

extension X.API.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/webhooks"
        HTTP.Query.form(X.API.Webhooks.Request.GetQuery.self)
    }
}

extension X.API.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/webhooks"
        HTTP.Body.json(X.API.Webhooks.Request.Create.self)
    }
}

extension X.API.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/webhooks"
        \.webhookId
    }
}

extension X.API.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/webhooks"
        \.webhookId
    }
}

extension X.API.Webhooks {
    public enum Request {}
}

extension X.API.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("webhook_config.fields")
        public var webhookConfigFields: X.Joined<X.API.Webhooks.Request.GetQuery.WebhookConfigFields>?

        public init(webhookConfigFields: X.Joined<X.API.Webhooks.Request.GetQuery.WebhookConfigFields>? = nil) {
            self.webhookConfigFields = webhookConfigFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension X.API.Webhooks.Request.GetQuery {
    public enum WebhookConfigFields: String, Hashable, Sendable, Form.Coded {
        case createdAt = "created_at"
        case id
        case url
        case valid
    }
}
