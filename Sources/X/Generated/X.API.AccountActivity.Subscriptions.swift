public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.AccountActivity {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var count: X.API.AccountActivity.Subscriptions.Count { get }
        }
    }
}

extension X.API.AccountActivity.Subscriptions: HTTP.Interface {}
