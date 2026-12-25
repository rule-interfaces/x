public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatGroupMembersResponseData: Hashable, Sendable, JSON.Coded {
        public var removed: Bool

        public init(removed: Bool) {
            self.removed = removed
        }
    }
}
