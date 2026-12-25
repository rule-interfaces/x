public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retweets: Retweets.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Users.Retweets.Request.Create) async throws(X.Failure) -> X.RepostPostResponse
            func delete(id: String, sourceTweetId: String) async throws(X.Failure) -> X.UnrepostPostResponse
        }
    }
}

extension X.API.Users.Retweets: HTTP.Interface {}

extension X.API.Users.Retweets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "retweets"
        HTTP.Body.json(X.API.Users.Retweets.Request.Create.self)
    }
}

extension X.API.Users.Retweets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "retweets"
        \.sourceTweetId
    }
}

extension X.API.Users.Retweets {
    public enum Request {}
}

extension X.API.Users.Retweets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tweetId: String

        public init(tweetId: String) {
            self.tweetId = tweetId
        }
    }
}
