public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Bots {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Bots.Token.Request.Create) async throws(X.Failure) -> X.RotateBotTokenResponse
            func delete(id: String) async throws(X.Failure) -> X.RevokeBotTokenResponse
        }
    }
}

extension X.API.Bots.Token: HTTP.Interface {}

extension X.API.Bots.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/bots"
        \.id
        "token"
        HTTP.Body.json(X.API.Bots.Token.Request.Create.self)
    }
}

extension X.API.Bots.Token.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/bots"
        \.id
        "token"
    }
}

extension X.API.Bots.Token {
    public enum Request {}
}

extension X.API.Bots.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?

        public init(scopes: [String]? = nil) {
            self.scopes = scopes
        }
    }
}
