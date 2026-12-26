public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Likes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sample10: Sample10.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts2.Likes.Sample10.Stream { get }
        }
    }
}

extension XContracts2.Likes.Sample10: HTTP.Interface {}
