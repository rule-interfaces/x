public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Likes: Likes.Interface, Sendable {
        public protocol Interface {
            var compliance: X.API.Likes.Compliance { get }
            var firehose: X.API.Likes.Firehose { get }
            var sample10: X.API.Likes.Sample10 { get }
        }
    }
}

extension X.API.Likes: HTTP.Interface {}
