import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts3.Users.Bookmarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts3.Users.Bookmarks.Folders.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders, X.GetUsersBookmarkFoldersResponse>
            func create(
                id: String,
                _ request: XContracts3.Users.Bookmarks.Folders.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders, X.CreateUsersBookmarkFolderResponse>
            func get(
                id: String,
                folderId: String,
                _ query: XContracts3.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders, X.GetUsersBookmarksByFolderIdResponse>
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders: HTTP.Interface {}

extension XContracts3.Users.Bookmarks.Folders.GetIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks/folders"
        HTTP.Query.form(XContracts3.Users.Bookmarks.Folders.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders>, HTTP.Reply.JSON<X.GetUsersBookmarkFoldersResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders.self), HTTP.Reply.JSON(X.GetUsersBookmarkFoldersResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Bookmarks.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "bookmarks/folders"
        HTTP.Body.json(XContracts3.Users.Bookmarks.Folders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateUsersBookmarkFolderResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateUsersBookmarkFolderResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Users.Bookmarks.Folders.GetIdFolderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        \.id
        "bookmarks/folders"
        \.folderId
        HTTP.Query.form(XContracts3.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders>, HTTP.Reply.JSON<X.GetUsersBookmarksByFolderIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders.self), HTTP.Reply.JSON(X.GetUsersBookmarksByFolderIdResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts3.Users.Bookmarks.Folders {
    public enum Request {}
}

extension XContracts3.Users.Bookmarks.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?

        public init(maxResults: Int32? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdFolderIdQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?

        public init(maxResults: Int32? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders {
    public enum Reply {}
}

extension XContracts3.Users.Bookmarks.Folders.Reply {
    public struct GetIdQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Reply {
    public struct GetIdFolderIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
