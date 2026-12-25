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
