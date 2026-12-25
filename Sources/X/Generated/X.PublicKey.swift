public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var connectedApps: [X.PublicKey.ConnectedApps]?
        public var connectedAppsBindingSignature: String?
        public var connectedAppsVersion: String?
        public var identityPublicKeySignature: String?
        public var juiceboxConfig: JSON?
        public var publicKey: String?
        public var publicKeyVersion: String?
        public var signingPublicKey: String?
        public var userId: String?

        public init(
            connectedApps: [X.PublicKey.ConnectedApps]? = nil,
            connectedAppsBindingSignature: String? = nil,
            connectedAppsVersion: String? = nil,
            identityPublicKeySignature: String? = nil,
            juiceboxConfig: JSON? = nil,
            publicKey: String? = nil,
            publicKeyVersion: String? = nil,
            signingPublicKey: String? = nil,
            userId: String? = nil
        ) {
            self.connectedApps = connectedApps
            self.connectedAppsBindingSignature = connectedAppsBindingSignature
            self.connectedAppsVersion = connectedAppsVersion
            self.identityPublicKeySignature = identityPublicKeySignature
            self.juiceboxConfig = juiceboxConfig
            self.publicKey = publicKey
            self.publicKeyVersion = publicKeyVersion
            self.signingPublicKey = signingPublicKey
            self.userId = userId
        }
    }
}

extension X.PublicKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedApps: Hashable, Sendable, JSON.Coded {
        public var clientAppId: String?
        public var identityPublicKeySignature: String?
        public var ownerId: String?
        public var publicKey: String?
        public var publicKeyVersion: String?
        public var signingPublicKey: String?

        public init(
            clientAppId: String? = nil,
            identityPublicKeySignature: String? = nil,
            ownerId: String? = nil,
            publicKey: String? = nil,
            publicKeyVersion: String? = nil,
            signingPublicKey: String? = nil
        ) {
            self.clientAppId = clientAppId
            self.identityPublicKeySignature = identityPublicKeySignature
            self.ownerId = ownerId
            self.publicKey = publicKey
            self.publicKeyVersion = publicKeyVersion
            self.signingPublicKey = signingPublicKey
        }
    }
}
