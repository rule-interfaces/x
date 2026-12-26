public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Users.Item {
    public struct Bookmarks: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var bookmarks: X.Path.Users.Item.Bookmarks { .init(contract: contract, id: id) }
}

extension X.Path.Users.Item.Bookmarks {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.GetUsersBookmarksResponse {
        try await self.contract.users.bookmarks.get(
            id: self.id,
            XContracts3.Users.Bookmarks.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        ).body
    }

    public func create(_ headers: XContracts3.Users.Bookmarks.Request.CreateHeaders, _ request: XContracts3.Users.Bookmarks.Request.Create) async throws(X.Failure) -> X.CreateUsersBookmarkResponse {
        try await self.contract.users.bookmarks.create(id: self.id, headers, request).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts3.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.GetHeaders, X.GetUsersBookmarksResponse> {
        try await self.contract.users.bookmarks.get(
            id: self.id,
            XContracts3.Users.Bookmarks.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        )
    }

    public func createReply(
        _ headers: XContracts3.Users.Bookmarks.Request.CreateHeaders,
        _ request: XContracts3.Users.Bookmarks.Request.Create
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Users.Bookmarks.Reply.CreateHeaders, X.CreateUsersBookmarkResponse> {
        try await self.contract.users.bookmarks.create(id: self.id, headers, request)
    }
}
