public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            var all: X.API.Tweets.Counts.All { get }
            var recent: X.API.Tweets.Counts.Recent { get }
        }
    }
}

extension X.API.Tweets.Counts: HTTP.Interface {}
