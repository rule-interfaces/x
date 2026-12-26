public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUsersBookmarkResponseData: Hashable, Sendable, JSON.Coded {
        public var bookmarked: Bool

        public init(bookmarked: Bool) {
            self.bookmarked = bookmarked
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUserBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}
