public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectChatGroupAdminRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var rejected: Bool

        public init(rejected: Bool) {
            self.rejected = rejected
        }
    }
}
