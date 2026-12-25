public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Media.Amplify {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Programs: Programs.Interface, Sendable {
        public protocol Interface {
            var posts: X.API.Media.Amplify.Programs.Posts { get }
            func get() async throws(X.Failure) -> X.GetAmplifyProgramsResponse
            func get(programId: String) async throws(X.Failure) -> X.GetAmplifyProgramResponse
        }
    }
}

extension X.API.Media.Amplify.Programs: HTTP.Interface {}

extension X.API.Media.Amplify.Programs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
    }
}

extension X.API.Media.Amplify.Programs.GetProgramId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/amplify/programs"
        \.programId
    }
}
