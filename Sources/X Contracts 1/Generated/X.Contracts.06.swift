public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1.AccountActivity.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var all: XContracts1.AccountActivity.Webhooks.Subscriptions.All { get }
        }
    }
}

extension XContracts1.AccountActivity.Webhooks.Subscriptions: HTTP.Interface {}

extension XContracts1.AccountActivity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var subscriptions: XContracts1.AccountActivity.Webhooks.Subscriptions { get }
        }
    }
}

extension XContracts1.AccountActivity.Webhooks: HTTP.Interface {}
