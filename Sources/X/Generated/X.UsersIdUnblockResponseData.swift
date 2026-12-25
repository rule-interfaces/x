public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdUnblockResponseData: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool

        public init(blocking: Bool) {
            self.blocking = blocking
        }
    }
}
