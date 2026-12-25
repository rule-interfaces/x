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

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicKeys: PublicKeys.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Users.PublicKeys.Request.GetQueryQuery) async throws(X.Failure) -> X.GetUsersPublicKeysResponse
            func get(id: String, _ query: X.API.Users.PublicKeys.Request.GetIdQuery) async throws(X.Failure) -> X.GetUsersPublicKeyResponse
            func create(id: String, _ request: X.API.Users.PublicKeys.Request.Create) async throws(X.Failure) -> X.AddUserPublicKeyResponse
        }
    }
}

extension X.API.Users.PublicKeys: HTTP.Interface {}

extension X.API.Users.PublicKeys.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users/public_keys"
        HTTP.Query.form(X.API.Users.PublicKeys.Request.GetQueryQuery.self)
    }
}

extension X.API.Users.PublicKeys.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "public_keys"
        HTTP.Query.form(X.API.Users.PublicKeys.Request.GetIdQuery.self)
    }
}

extension X.API.Users.PublicKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "public_keys"
        HTTP.Body.json(X.API.Users.PublicKeys.Request.Create.self)
    }
}

extension X.API.Users.PublicKeys {
    public enum Request {}
}

extension X.API.Users.PublicKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        @Named("public_key.fields")
        public var publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetQueryQuery.PublicKeyFields>?

        public init(ids: X.Joined<String>, publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetQueryQuery.PublicKeyFields>? = nil) {
            self.ids = ids
            self.publicKeyFields = publicKeyFields
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("public_key.fields")
        public var publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>?

        public init(publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil) {
            self.publicKeyFields = publicKeyFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKey: X.AddUserPublicKeyPublicKey

        public init(publicKey: X.AddUserPublicKeyPublicKey) {
            self.publicKey = publicKey
        }
    }
}

extension X.API.Users.PublicKeys.Request.GetQueryQuery {
    public enum PublicKeyFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Users.PublicKeys.Request.GetIdQuery {
    public enum PublicKeyFields: String, Hashable, Sendable, Form.Coded {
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
