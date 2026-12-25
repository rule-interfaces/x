public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Users.Bookmarks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Users.Bookmarks.Folders.Request.GetIdQueryQuery) async throws(X.Failure) -> X.GetUsersBookmarkFoldersResponse
            func create(id: String, _ request: X.API.Users.Bookmarks.Folders.Request.Create) async throws(X.Failure) -> X.CreateUsersBookmarkFolderResponse
            func get(id: String, folderId: String, _ query: X.API.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery) async throws(X.Failure) -> X.GetUsersBookmarksByFolderIdResponse
        }
    }
}

extension X.API.Users.Bookmarks.Folders: HTTP.Interface {}

extension X.API.Users.Bookmarks.Folders.GetIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks/folders"
        HTTP.Query.form(X.API.Users.Bookmarks.Folders.Request.GetIdQueryQuery.self)
    }
}

extension X.API.Users.Bookmarks.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "bookmarks/folders"
        HTTP.Body.json(X.API.Users.Bookmarks.Folders.Request.Create.self)
    }
}

extension X.API.Users.Bookmarks.Folders.GetIdFolderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks/folders"
        \.folderId
        HTTP.Query.form(X.API.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery.self)
    }
}

extension X.API.Users.Bookmarks.Folders {
    public enum Request {}
}

extension X.API.Users.Bookmarks.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdFolderIdQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}
