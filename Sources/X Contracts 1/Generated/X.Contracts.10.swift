public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts1.Activity.Stream { get }
            var subscriptions: XContracts1.Activity.Subscriptions { get }
        }
    }
}

extension XContracts1.Activity: HTTP.Interface {}
