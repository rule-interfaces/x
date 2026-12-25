public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddUserPublicKeyResponseData: Hashable, Sendable, JSON.Coded {
        public var juiceboxConfig: JSON?
        public var publicKeyVersion: String?

        public init(juiceboxConfig: JSON? = nil, publicKeyVersion: String? = nil) {
            self.juiceboxConfig = juiceboxConfig
            self.publicKeyVersion = publicKeyVersion
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdBlockResponseData: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool

        public init(blocking: Bool) {
            self.blocking = blocking
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdUnblockResponseData: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool

        public init(blocking: Bool) {
            self.blocking = blocking
        }
    }
}
