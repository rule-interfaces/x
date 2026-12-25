public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Spaces {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var creatorIds: X.API.Spaces.By.CreatorIds { get }
        }
    }
}

extension X.API.Spaces.By: HTTP.Interface {}
