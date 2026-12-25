public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Label: Label.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Tweets.Label.Stream { get }
        }
    }
}

extension X.API.Tweets.Label: HTTP.Interface {}
