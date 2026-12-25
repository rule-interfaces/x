public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var streamKey: X.API.Sources.StreamKey { get }
            func get() async throws(X.Failure) -> X.ListSourcesResponse
            func create(_ request: X.API.Sources.Request.Create) async throws(X.Failure) -> X.CreateSourceResponse
            func get(id: String) async throws(X.Failure) -> X.GetSourceResponse
            func replace(id: String, _ request: X.API.Sources.Request.Replace) async throws(X.Failure) -> X.UpdateSourceResponse
            func delete(id: String) async throws(X.Failure) -> X.DeleteSourceResponse
        }
    }
}

extension X.API.Sources: HTTP.Interface {}

extension X.API.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/sources"
    }
}

extension X.API.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sources"
        HTTP.Body.json(X.API.Sources.Request.Create.self)
    }
}

extension X.API.Sources.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/sources"
        \.id
    }
}

extension X.API.Sources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/sources"
        \.id
        HTTP.Body.json(X.API.Sources.Request.Replace.self)
    }
}

extension X.API.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/sources"
        \.id
    }
}

extension X.API.Sources {
    public enum Request {}
}

extension X.API.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: String

        public init(name: String, region: String) {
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
