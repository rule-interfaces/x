public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnsureAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var created: Bool

        public init(accountId: String, created: Bool) {
            self.accountId = accountId
            self.created = created
        }
    }
}
