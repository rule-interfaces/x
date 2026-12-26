public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersPublicKeysResponse: Hashable, Sendable, JSON.Coded {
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
    public struct GetUsersPublicKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.PublicKey]?
        public var errors: [X.Problem]?

        public init(data: [X.PublicKey]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
