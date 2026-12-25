public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hidden: Hidden.Interface, Sendable {
        public protocol Interface {
            func replace(tweetId: String, _ request: X.API.Tweets.Hidden.Request.Replace) async throws(X.Failure) -> X.HidePostsReplyResponse
        }
    }
}

extension X.API.Tweets.Hidden: HTTP.Interface {}

extension X.API.Tweets.Hidden.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/tweets"
        \.tweetId
        "hidden"
        HTTP.Body.json(X.API.Tweets.Hidden.Request.Replace.self)
    }
}

extension X.API.Tweets.Hidden {
    public enum Request {}
}

extension X.API.Tweets.Hidden.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool

        public init(hidden: Bool) {
            self.hidden = hidden
        }
    }
}
