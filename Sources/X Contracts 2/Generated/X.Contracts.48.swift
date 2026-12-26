public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            var drafts: XContracts2.Posts.Drafts { get }
        }
    }
}

extension XContracts2.Posts: HTTP.Interface {}
