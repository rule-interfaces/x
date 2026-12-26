public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsersBookmarksByFolderIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetUsersBookmarksByFolderIdResponse.Data]?
        public var errors: [X.Problem]?
        public var meta: X.GetUsersBookmarksByFolderIdResponse.Meta?

        public init(data: [X.GetUsersBookmarksByFolderIdResponse.Data]? = nil, errors: [X.Problem]? = nil, meta: X.GetUsersBookmarksByFolderIdResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetUsersBookmarksByFolderIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension X.GetUsersBookmarksByFolderIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int32?

        public init(nextToken: String? = nil, resultCount: Int32? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
