public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Likes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Likes.Compliance.Stream { get }
        }
    }
}

extension X.API.Likes.Compliance: HTTP.Interface {}
