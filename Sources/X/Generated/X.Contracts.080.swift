public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Amplify: Amplify.Interface, Sendable {
        public protocol Interface {
            var posts: X.API.Media.Amplify.Posts { get }
            var programs: X.API.Media.Amplify.Programs { get }
        }
    }
}

extension X.API.Media.Amplify: HTTP.Interface {}
