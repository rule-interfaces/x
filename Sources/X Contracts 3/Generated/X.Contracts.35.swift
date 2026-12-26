public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var credits: XContracts3.Usage.Credits { get }
            var tweets: XContracts3.Usage.Tweets { get }
        }
    }
}

extension XContracts3.Usage: HTTP.Interface {}
