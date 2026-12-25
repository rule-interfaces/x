public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Activity.Stream { get }
            var subscriptions: X.API.Activity.Subscriptions { get }
        }
    }
}

extension X.API.Activity: HTTP.Interface {}
