public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1.AccountActivity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var count: XContracts1.AccountActivity.Subscriptions.Count { get }
        }
    }
}

extension XContracts1.AccountActivity.Subscriptions: HTTP.Interface {}
