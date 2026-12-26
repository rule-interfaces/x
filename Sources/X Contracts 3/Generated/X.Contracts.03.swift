public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts3.Tweets.Compliance.Stream { get }
        }
    }
}

extension XContracts3.Tweets.Compliance: HTTP.Interface {}
