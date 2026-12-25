public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Tweets.Compliance.Stream { get }
        }
    }
}

extension X.API.Tweets.Compliance: HTTP.Interface {}
