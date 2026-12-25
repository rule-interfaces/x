public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetDeveloperAccountResponse
            func create(_ request: X.API.Account.Request.Create) async throws(X.Failure) -> X.EnsureAccountResponse
        }
    }
}

extension X.API.Account: HTTP.Interface {}

extension X.API.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/account"
    }
}

extension X.API.Account.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account"
        HTTP.Body.json(X.API.Account.Request.Create.self)
    }
}

extension X.API.Account {
    public enum Request {}
}

extension X.API.Account.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: String?

        public init(metadata: String? = nil) {
            self.metadata = metadata
        }
    }
}
