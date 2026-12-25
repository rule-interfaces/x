public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sample10: Sample10.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Tweets.Sample10.Stream { get }
        }
    }
}

extension X.API.Tweets.Sample10: HTTP.Interface {}
