public import HTTP
public import HTTP_Router_Interface
public import Interface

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
