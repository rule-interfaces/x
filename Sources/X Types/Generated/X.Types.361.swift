public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdBlockResponseData: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool

        public init(blocking: Bool) {
            self.blocking = blocking
        }
    }
}
