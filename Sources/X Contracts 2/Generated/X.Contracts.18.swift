public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Likes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firehose: Firehose.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts2.Likes.Firehose.Stream { get }
        }
    }
}

extension XContracts2.Likes.Firehose: HTTP.Interface {}
