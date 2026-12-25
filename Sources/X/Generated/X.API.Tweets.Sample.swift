public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sample: Sample.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Tweets.Sample.Stream { get }
        }
    }
}

extension X.API.Tweets.Sample: HTTP.Interface {}
