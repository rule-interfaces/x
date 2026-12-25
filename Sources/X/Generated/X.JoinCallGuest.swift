public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallGuest: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var avatarUrl: String?

        public init(displayName: String, avatarUrl: String? = nil) {
            self.displayName = displayName
            self.avatarUrl = avatarUrl
        }
    }
}
