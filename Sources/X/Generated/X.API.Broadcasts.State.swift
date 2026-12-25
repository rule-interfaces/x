public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Broadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func replace(id: String, _ request: X.API.Broadcasts.State.Request.Replace) async throws(X.Failure) -> X.UpdateBroadcastStateResponse
        }
    }
}

extension X.API.Broadcasts.State: HTTP.Interface {}

extension X.API.Broadcasts.State.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        "state"
        HTTP.Body.json(X.API.Broadcasts.State.Request.Replace.self)
    }
}

extension X.API.Broadcasts.State {
    public enum Request {}
}

extension X.API.Broadcasts.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var chatOption: Int64?
        public var locale: String?
        public var shouldNotTweet: Bool?
        public var title: String?

        public init(state: String, chatOption: Int64? = nil, locale: String? = nil, shouldNotTweet: Bool? = nil, title: String? = nil) {
            self.state = state
            self.chatOption = chatOption
            self.locale = locale
            self.shouldNotTweet = shouldNotTweet
            self.title = title
        }
    }
}
