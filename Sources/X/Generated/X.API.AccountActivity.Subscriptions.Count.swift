public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.AccountActivity.Subscriptions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetAccountActivitySubscriptionCountResponse
        }
    }
}

extension X.API.AccountActivity.Subscriptions.Count: HTTP.Interface {}

extension X.API.AccountActivity.Subscriptions.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/account_activity/subscriptions/count"
    }
}
