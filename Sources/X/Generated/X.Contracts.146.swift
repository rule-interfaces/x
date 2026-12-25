public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var credits: X.API.Usage.Credits { get }
            var tweets: X.API.Usage.Tweets { get }
        }
    }
}

extension X.API.Usage: HTTP.Interface {}
