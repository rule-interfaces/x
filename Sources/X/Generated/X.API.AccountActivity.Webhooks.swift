public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.AccountActivity {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var subscriptions: X.API.AccountActivity.Webhooks.Subscriptions { get }
        }
    }
}

extension X.API.AccountActivity.Webhooks: HTTP.Interface {}
