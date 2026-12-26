public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataDomainRestrictions: Hashable, Sendable, JSON.Coded {
        public var whitelist: [String]

        public init(whitelist: [String]) {
            self.whitelist = whitelist
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataFoundMediaOrigin: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var provider: String

        public init(id: String, provider: String) {
            self.id = id
            self.provider = provider
        }
    }
}
