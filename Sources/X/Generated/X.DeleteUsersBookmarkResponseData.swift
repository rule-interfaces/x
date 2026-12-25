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
