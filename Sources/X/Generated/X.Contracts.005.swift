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

extension X.API.AccountActivity {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var subscriptions: X.API.AccountActivity.Webhooks.Subscriptions { get }
        }
    }
}

extension X.API.AccountActivity.Webhooks: HTTP.Interface {}

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountActivity: AccountActivity.Interface, Sendable {
        public protocol Interface {
            var subscriptions: X.API.AccountActivity.Subscriptions { get }
            var webhooks: X.API.AccountActivity.Webhooks { get }
        }
    }
}

extension X.API.AccountActivity: HTTP.Interface {}
