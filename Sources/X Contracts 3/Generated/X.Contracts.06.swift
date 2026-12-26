public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            var all: XContracts3.Tweets.Counts.All { get }
            var recent: XContracts3.Tweets.Counts.Recent { get }
        }
    }
}

extension XContracts3.Tweets.Counts: HTTP.Interface {}
