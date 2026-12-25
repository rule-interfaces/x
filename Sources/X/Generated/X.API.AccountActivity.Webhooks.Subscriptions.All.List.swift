public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.AccountActivity.Webhooks.Subscriptions.All {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(webhookId: String) async throws(X.Failure) -> X.GetAccountActivitySubscriptionsResponse
        }
    }
}

extension X.API.AccountActivity.Webhooks.Subscriptions.All.List: HTTP.Interface {}

extension X.API.AccountActivity.Webhooks.Subscriptions.All.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/account_activity/webhooks"
        \.webhookId
        "subscriptions/all/list"
    }
}
