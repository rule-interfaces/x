public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeveloperAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var createdAt: String
        public var name: String

        public init(accountId: String, createdAt: String, name: String) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.name = name
        }
    }
}
