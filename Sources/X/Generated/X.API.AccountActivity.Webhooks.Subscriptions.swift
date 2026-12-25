public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.AccountActivity.Webhooks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var all: X.API.AccountActivity.Webhooks.Subscriptions.All { get }
        }
    }
}

extension X.API.AccountActivity.Webhooks.Subscriptions: HTTP.Interface {}
