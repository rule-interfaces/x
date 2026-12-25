import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Broadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cohosts: Cohosts.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Broadcasts.Cohosts.Request.GetQuery) async throws(X.Failure) -> X.GetBroadcastCohostsResponse
            func create(id: String, _ request: X.API.Broadcasts.Cohosts.Request.Create) async throws(X.Failure) -> X.InviteBroadcastCohostResponse
            func replace(id: String, userId: String, _ request: X.API.Broadcasts.Cohosts.Request.Replace) async throws(X.Failure) -> X.UpdateBroadcastCohostResponse
            func delete(id: String, userId: String) async throws(X.Failure) -> X.RemoveBroadcastCohostResponse
        }
    }
}

extension X.API.Broadcasts.Cohosts: HTTP.Interface {}

extension X.API.Broadcasts.Cohosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/broadcasts"
        \.id
        "cohosts"
        HTTP.Query.form(X.API.Broadcasts.Cohosts.Request.GetQuery.self)
    }
}

extension X.API.Broadcasts.Cohosts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/broadcasts"
        \.id
        "cohosts"
        HTTP.Body.json(X.API.Broadcasts.Cohosts.Request.Create.self)
    }
}

extension X.API.Broadcasts.Cohosts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/broadcasts"
        \.id
        "cohosts"
        \.userId
        HTTP.Body.json(X.API.Broadcasts.Cohosts.Request.Replace.self)
    }
}

extension X.API.Broadcasts.Cohosts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/broadcasts"
        \.id
        "cohosts"
        \.userId
    }
}

extension X.API.Broadcasts.Cohosts {
    public enum Request {}
}

extension X.API.Broadcasts.Cohosts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("broadcast_cohost.fields")
        public var broadcastCohostFields: X.Joined<X.API.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>?

        public init(broadcastCohostFields: X.Joined<X.API.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>? = nil) {
            self.broadcastCohostFields = broadcastCohostFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var onAir: Bool

        public init(onAir: Bool) {
            self.onAir = onAir
        }
    }
}

extension X.API.Broadcasts.Cohosts.Request.GetQuery {
    public enum BroadcastCohostFields: String, Hashable, Sendable, Form.Coded {
        case onAir = "on_air"
        case state
        case userId = "user_id"
    }
}
