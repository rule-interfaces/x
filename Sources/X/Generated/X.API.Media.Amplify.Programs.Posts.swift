public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Media.Amplify.Programs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func get(programId: String) async throws(X.Failure) -> X.GetAmplifyProgramPostsResponse
        }
    }
}

extension X.API.Media.Amplify.Programs.Posts: HTTP.Interface {}

extension X.API.Media.Amplify.Programs.Posts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
        \.programId
        "posts"
    }
}
