public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Notes.Search {
    public struct PostsEligibleForNotes: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Notes.Search {
    public var postsEligibleForNotes: X.Path.Notes.Search.PostsEligibleForNotes { .init(contract: contract) }
}

extension X.Path.Notes.Search.PostsEligibleForNotes {
    public func get(
        testMode: Bool,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postSelection: String? = nil,
        postFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> X.SearchEligiblePostsResponse {
        try await self.contract.notes.search.postsEligibleForNotes.get(
            XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery(
                testMode: testMode,
                maxResults: maxResults,
                paginationToken: paginationToken,
                postSelection: postSelection,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        ).body
    }

    public func getReply(
        testMode: Bool,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        postSelection: String? = nil,
        postFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PostFields>? = nil,
        expansions: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.UserFields>? = nil,
        mediaFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.MediaFields>? = nil,
        pollFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PollFields>? = nil,
        placeFields: X.Joined<XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PlaceFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Notes.Search.PostsEligibleForNotes.Reply.GetHeaders, X.SearchEligiblePostsResponse> {
        try await self.contract.notes.search.postsEligibleForNotes.get(
            XContracts2.Notes.Search.PostsEligibleForNotes.Request.GetQuery(
                testMode: testMode,
                maxResults: maxResults,
                paginationToken: paginationToken,
                postSelection: postSelection,
                postFields: postFields,
                expansions: expansions,
                userFields: userFields,
                mediaFields: mediaFields,
                pollFields: pollFields,
                placeFields: placeFields
            )
        )
    }
}
