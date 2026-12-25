public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var all: X.API.Tweets.Search.All { get }
            var recent: X.API.Tweets.Search.Recent { get }
            var stream: X.API.Tweets.Search.Stream { get }
            var webhooks: X.API.Tweets.Search.Webhooks { get }
        }
    }
}

extension X.API.Tweets.Search: HTTP.Interface {}
