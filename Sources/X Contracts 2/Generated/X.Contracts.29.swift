public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Amplify: Amplify.Interface, Sendable {
        public protocol Interface {
            var posts: XContracts2.Media.Amplify.Posts { get }
            var programs: XContracts2.Media.Amplify.Programs { get }
        }
    }
}

extension XContracts2.Media.Amplify: HTTP.Interface {}
