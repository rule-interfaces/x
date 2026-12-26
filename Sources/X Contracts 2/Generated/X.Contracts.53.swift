public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Spaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var creatorIds: XContracts2.Spaces.By.CreatorIds { get }
        }
    }
}

extension XContracts2.Spaces.By: HTTP.Interface {}
