public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Bookmarks {
    public struct Folders: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item.Bookmarks {
    public var folders: X.Path.Users.Item.Bookmarks.Folders { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Bookmarks.Folders {
    public func get(maxResults: Int32? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetUsersBookmarkFoldersResponse {
        try await self.contract.users.bookmarks.folders.get(id: self.id, XContracts3.Users.Bookmarks.Folders.Request.GetIdQuery(maxResults: maxResults, paginationToken: paginationToken)).body
    }

    public func create(name: String) async throws(X.Failure) -> X.CreateUsersBookmarkFolderResponse {
        try await self.contract.users.bookmarks.folders.create(id: self.id, XContracts3.Users.Bookmarks.Folders.Request.Create(name: name)).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders, X.GetUsersBookmarkFoldersResponse> {
        try await self.contract.users.bookmarks.folders.get(id: self.id, XContracts3.Users.Bookmarks.Folders.Request.GetIdQuery(maxResults: maxResults, paginationToken: paginationToken))
    }

    public func createReply(name: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.CreateHeaders, X.CreateUsersBookmarkFolderResponse> {
        try await self.contract.users.bookmarks.folders.create(id: self.id, XContracts3.Users.Bookmarks.Folders.Request.Create(name: name))
    }
}
