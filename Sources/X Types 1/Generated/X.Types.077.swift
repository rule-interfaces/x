public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableChatGroupInviteResponseData: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool

        public init(disabled: Bool) {
            self.disabled = disabled
        }
    }
}
