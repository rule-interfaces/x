import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicKeys: PublicKeys.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts3.Users.PublicKeys.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.GetQueryHeaders, X.GetUsersPublicKeysResponse>
            func get(
                id: String,
                _ query: XContracts3.Users.PublicKeys.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.GetIdHeaders, X.GetUsersPublicKeyResponse>
            func create(
                id: String,
                _ request: XContracts3.Users.PublicKeys.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.PublicKeys.Reply.CreateHeaders, X.AddUserPublicKeyResponse>
        }
    }
}

extension XContracts3.Users.PublicKeys: HTTP.Interface {}

extension XContracts3.Users.PublicKeys.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users/public_keys"
        HTTP.Query.form(XContracts3.Users.PublicKeys.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.PublicKeys.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetUsersPublicKeysResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.PublicKeys.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetUsersPublicKeysResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.PublicKeys.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "public_keys"
        HTTP.Query.form(XContracts3.Users.PublicKeys.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.PublicKeys.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetUsersPublicKeyResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.PublicKeys.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetUsersPublicKeyResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.PublicKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "public_keys"
        HTTP.Body.json(XContracts3.Users.PublicKeys.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.PublicKeys.Reply.CreateHeaders>, HTTP.Reply.JSON<X.AddUserPublicKeyResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.PublicKeys.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.AddUserPublicKeyResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.PublicKeys {
    public enum Request {}
}

extension XContracts3.Users.PublicKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("public_key.fields")
        public var publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetQuery.PublicKeyFields>?

        public init(ids: X.Joined<String>, publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetQuery.PublicKeyFields>? = nil) {
            self.ids = ids
            self.publicKeyFields = publicKeyFields
        }
    }
}

extension XContracts3.Users.PublicKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("public_key.fields")
        public var publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>?

        public init(publicKeyFields: X.Joined<XContracts3.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil) {
            self.publicKeyFields = publicKeyFields
        }
    }
}

extension XContracts3.Users.PublicKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKey: X.AddUserPublicKeyPublicKey

        public init(publicKey: X.AddUserPublicKeyPublicKey) {
            self.publicKey = publicKey
        }
    }
}

extension XContracts3.Users.PublicKeys {
    public enum Reply {}
}

extension XContracts3.Users.PublicKeys.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.PublicKeys.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.PublicKeys.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.PublicKeys.Request.GetQuery.PublicKeyFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.PublicKeys.Request.GetQuery {
    public enum PublicKeyFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectedApps = "connected_apps"
        case connectedAppsBindingSignature = "connected_apps_binding_signature"
        case connectedAppsVersion = "connected_apps_version"
        case identityPublicKeySignature = "identity_public_key_signature"
        case juiceboxConfig = "juicebox_config"
        case publicKey = "public_key"
        case publicKeyVersion = "public_key_version"
        case signingPublicKey = "signing_public_key"
        case userId = "user_id"
    }
}

extension XContracts3.Users.PublicKeys.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.PublicKeys.Reply.GetQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields {
    public var description: String { rawValue }
}

extension XContracts3.Users.PublicKeys.Request.GetIdQuery {
    public enum PublicKeyFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectedApps = "connected_apps"
        case connectedAppsBindingSignature = "connected_apps_binding_signature"
        case connectedAppsVersion = "connected_apps_version"
        case identityPublicKeySignature = "identity_public_key_signature"
        case juiceboxConfig = "juicebox_config"
        case publicKey = "public_key"
        case publicKeyVersion = "public_key_version"
        case signingPublicKey = "signing_public_key"
        case userId = "user_id"
    }
}

extension XContracts3.Users.PublicKeys.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.PublicKeys.Reply.GetIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.PublicKeys.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.PublicKeys.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
