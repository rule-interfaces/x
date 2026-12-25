public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension X.API.AccountActivity.Webhooks.Subscriptions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var list: X.API.AccountActivity.Webhooks.Subscriptions.All.List { get }
            func get(webhookId: String) async throws(X.Failure) -> X.ValidateAccountActivitySubscriptionResponse
            func create(webhookId: String, _ request: JSON) async throws(X.Failure) -> X.CreateAccountActivitySubscriptionResponse
            func delete(webhookId: String, userId: String) async throws(X.Failure) -> X.DeleteAccountActivitySubscriptionResponse
        }
    }
}

extension X.API.AccountActivity.Webhooks.Subscriptions.All: HTTP.Interface {}

extension X.API.AccountActivity.Webhooks.Subscriptions.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions/all"
    }
}

extension X.API.AccountActivity.Webhooks.Subscriptions.All.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions/all"
        HTTP.Body.json(JSON.self)
    }
}

extension X.API.AccountActivity.Webhooks.Subscriptions.All.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions"
        \.userId
        "all"
    }
}
