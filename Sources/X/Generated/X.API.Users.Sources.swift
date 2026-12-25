public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(X.Failure) -> X.ListUserSourcesResponse
            func create(id: String, _ request: X.API.Users.Sources.Request.Create) async throws(X.Failure) -> X.CreateUserSourceResponse
            func get(id: String, sourceId: String) async throws(X.Failure) -> X.GetUserSourceResponse
            func replace(id: String, sourceId: String, _ request: X.API.Users.Sources.Request.Replace) async throws(X.Failure) -> X.UpdateUserSourceResponse
            func delete(id: String, sourceId: String) async throws(X.Failure) -> X.DeleteUserSourceResponse
        }
    }
}

extension X.API.Users.Sources: HTTP.Interface {}

extension X.API.Users.Sources.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "sources"
    }
}

extension X.API.Users.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "sources"
        HTTP.Body.json(X.API.Users.Sources.Request.Create.self)
    }
}

extension X.API.Users.Sources.GetIdSourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "sources"
        \.sourceId
    }
}

extension X.API.Users.Sources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/users"
        \.id
        "sources"
        \.sourceId
        HTTP.Body.json(X.API.Users.Sources.Request.Replace.self)
    }
}

extension X.API.Users.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/users"
        \.id
        "sources"
        \.sourceId
    }
}

extension X.API.Users.Sources {
    public enum Request {}
}

extension X.API.Users.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: String?

        public init(name: String, region: String? = nil) {
            self.name = name
            self.region = region
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
