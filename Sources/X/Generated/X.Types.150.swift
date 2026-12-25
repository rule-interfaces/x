public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersPublicKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.PublicKey]?
        public var errors: [X.Problem]?

        public init(data: [X.PublicKey]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddUserPublicKeyPublicKey: Hashable, Sendable, JSON.Coded {
        public var identityPublicKeySignature: String?
        public var publicKey: String?
        public var publicKeyFingerprint: String?
        public var registrationMethod: String?
        public var signingPublicKey: String?
        public var signingPublicKeySignature: String?

        public init(
            identityPublicKeySignature: String? = nil,
            publicKey: String? = nil,
            publicKeyFingerprint: String? = nil,
            registrationMethod: String? = nil,
            signingPublicKey: String? = nil,
            signingPublicKeySignature: String? = nil
        ) {
            self.identityPublicKeySignature = identityPublicKeySignature
            self.publicKey = publicKey
            self.publicKeyFingerprint = publicKeyFingerprint
            self.registrationMethod = registrationMethod
            self.signingPublicKey = signingPublicKey
            self.signingPublicKeySignature = signingPublicKeySignature
        }
    }
}
