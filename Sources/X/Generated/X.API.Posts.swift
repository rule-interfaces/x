public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            var drafts: X.API.Posts.Drafts { get }
        }
    }
}

extension X.API.Posts: HTTP.Interface {}
