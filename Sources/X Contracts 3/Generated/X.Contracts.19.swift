public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sample10: Sample10.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts3.Tweets.Sample10.Stream { get }
        }
    }
}

extension XContracts3.Tweets.Sample10: HTTP.Interface {}
