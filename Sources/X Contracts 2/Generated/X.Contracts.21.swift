public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Likes: Likes.Interface, Sendable {
        public protocol Interface {
            var compliance: XContracts2.Likes.Compliance { get }
            var firehose: XContracts2.Likes.Firehose { get }
            var sample10: XContracts2.Likes.Sample10 { get }
        }
    }
}

extension XContracts2.Likes: HTTP.Interface {}
