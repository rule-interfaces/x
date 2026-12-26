public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item.Bookmarks {
    public struct Folder: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let folderId: String
    }
}

extension X.Path.Users.Item.Bookmarks {
    public func folder(_ folderId: String) -> X.Path.Users.Item.Bookmarks.Folder { .init(contract: contract, id: id, folderId: folderId) }
}

extension X.Path.Users.Item.Bookmarks.Folder {
    public func get(maxResults: Int32? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetUsersBookmarksByFolderIdResponse {
        try await self.contract.users.bookmarks.folders.get(
            id: self.id,
            folderId: self.folderId,
            XContracts3.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery(maxResults: maxResults, paginationToken: paginationToken)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders, X.GetUsersBookmarksByFolderIdResponse> {
        try await self.contract.users.bookmarks.folders.get(
            id: self.id,
            folderId: self.folderId,
            XContracts3.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery(maxResults: maxResults, paginationToken: paginationToken)
        )
    }
}
