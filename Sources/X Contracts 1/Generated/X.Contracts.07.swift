public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountActivity: AccountActivity.Interface, Sendable {
        public protocol Interface {
            var subscriptions: XContracts1.AccountActivity.Subscriptions { get }
            var webhooks: XContracts1.AccountActivity.Webhooks { get }
        }
    }
}

extension XContracts1.AccountActivity: HTTP.Interface {}
