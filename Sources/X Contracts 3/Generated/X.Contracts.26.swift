public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var all: XContracts3.Tweets.Search.All { get }
            var recent: XContracts3.Tweets.Search.Recent { get }
            var stream: XContracts3.Tweets.Search.Stream { get }
            var webhooks: XContracts3.Tweets.Search.Webhooks { get }
        }
    }
}

extension XContracts3.Tweets.Search: HTTP.Interface {}
