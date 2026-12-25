public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firehose: Firehose.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Tweets.Firehose.Stream { get }
        }
    }
}

extension X.API.Tweets.Firehose: HTTP.Interface {}
