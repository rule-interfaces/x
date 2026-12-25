public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media.Amplify {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Media.Amplify.Posts.Request.Create) async throws(X.Failure) -> X.AddPostToAmplifyProgramsResponse
        }
    }
}

extension X.API.Media.Amplify.Posts: HTTP.Interface {}

extension X.API.Media.Amplify.Posts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/amplify/posts"
        HTTP.Body.json(X.API.Media.Amplify.Posts.Request.Create.self)
    }
}

extension X.API.Media.Amplify.Posts {
    public enum Request {}
}

extension X.API.Media.Amplify.Posts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var postId: String
        public var programIds: [String]
        public var blockedAdvertiserIds: [String]?
        public var promotionEndsAt: String?

        public init(postId: String, programIds: [String], blockedAdvertiserIds: [String]? = nil, promotionEndsAt: String? = nil) {
            self.postId = postId
            self.programIds = programIds
            self.blockedAdvertiserIds = blockedAdvertiserIds
            self.promotionEndsAt = promotionEndsAt
        }
    }
}
