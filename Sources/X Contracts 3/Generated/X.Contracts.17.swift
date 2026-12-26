public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sample: Sample.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts3.Tweets.Sample.Stream { get }
        }
    }
}

extension XContracts3.Tweets.Sample: HTTP.Interface {}
