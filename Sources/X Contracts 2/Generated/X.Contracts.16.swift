public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Likes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts2.Likes.Compliance.Stream { get }
        }
    }
}

extension XContracts2.Likes.Compliance: HTTP.Interface {}
