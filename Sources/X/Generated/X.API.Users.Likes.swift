public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Likes: Likes.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Users.Likes.Request.Create) async throws(X.Failure) -> X.LikePostResponse
            func delete(id: String, tweetId: String) async throws(X.Failure) -> X.UnlikePostResponse
        }
    }
}

extension X.API.Users.Likes: HTTP.Interface {}

extension X.API.Users.Likes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "likes"
        HTTP.Body.json(X.API.Users.Likes.Request.Create.self)
    }
}

extension X.API.Users.Likes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "likes"
        \.tweetId
    }
}

extension X.API.Users.Likes {
    public enum Request {}
}

extension X.API.Users.Likes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tweetId: String

        public init(tweetId: String) {
            self.tweetId = tweetId
        }
    }
}
