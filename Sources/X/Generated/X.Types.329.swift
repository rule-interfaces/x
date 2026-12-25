public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersBookmarkFoldersResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUsersBookmarkFolderResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUsersBookmarkResponseData: Hashable, Sendable, JSON.Coded {
        public var bookmarked: Bool

        public init(bookmarked: Bool) {
            self.bookmarked = bookmarked
        }
    }
}
