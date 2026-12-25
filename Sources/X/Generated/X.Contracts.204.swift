public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Notes: Sendable {
        let contract: X.API
        public var evaluate: X.Path.Notes.Evaluate { .init(contract: contract) }
        public var quota: X.Path.Notes.Quota { .init(contract: contract) }
        public var search: X.Path.Notes.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Notes.Item { .init(contract: contract, id: id) }
        public func create(info: X.CreateCommunityNotesInfo, postId: String, testMode: Bool) async throws(X.Failure) -> X.CreateCommunityNotesResponse {
            try await self.contract.notes.create(X.API.Notes.Request.Create(info: info, postId: postId, testMode: testMode)).body
        }
        public func createReply(
            info: X.CreateCommunityNotesInfo,
            postId: String,
            testMode: Bool
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Reply.CreateHeaders, X.CreateCommunityNotesResponse> {
            try await self.contract.notes.create(X.API.Notes.Request.Create(info: info, postId: postId, testMode: testMode))
        }

        public struct Evaluate: Sendable {
            let contract: X.API
            public func create(noteText: String, postId: String) async throws(X.Failure) -> X.EvaluateCommunityNotesResponse {
                try await self.contract.notes.evaluate.create(X.API.Notes.Evaluate.Request.Create(noteText: noteText, postId: postId)).body
            }
            public func createReply(noteText: String, postId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Evaluate.Reply.CreateHeaders, X.EvaluateCommunityNotesResponse> {
                try await self.contract.notes.evaluate.create(X.API.Notes.Evaluate.Request.Create(noteText: noteText, postId: postId))
            }
        }

        public struct Quota: Sendable {
            let contract: X.API
            public func get() async throws(X.Failure) -> X.GetCommunityNotesQuotaResponse { try await self.contract.notes.quota.get().body }
            public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Quota.Reply.GetHeaders, X.GetCommunityNotesQuotaResponse> { try await self.contract.notes.quota.get() }
        }

        public struct Search: Sendable {
            let contract: X.API
            public var notesWritten: X.Path.Notes.Search.NotesWritten { .init(contract: contract) }
            public var postsEligibleForNotes: X.Path.Notes.Search.PostsEligibleForNotes { .init(contract: contract) }

            public struct NotesWritten: Sendable {
                let contract: X.API
                public func get(
                    testMode: Bool,
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    noteFields: X.Joined<X.API.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil
                ) async throws(X.Failure) -> X.SearchCommunityNotesWrittenResponse {
                    try await self.contract.notes.search.notesWritten.get(
                        X.API.Notes.Search.NotesWritten.Request.GetQuery(testMode: testMode, maxResults: maxResults, paginationToken: paginationToken, noteFields: noteFields)
                    ).body
                }
                public func getReply(
                    testMode: Bool,
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    noteFields: X.Joined<X.API.Notes.Search.NotesWritten.Request.GetQuery.NoteFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Search.NotesWritten.Reply.GetHeaders, X.SearchCommunityNotesWrittenResponse> {
                    try await self.contract.notes.search.notesWritten.get(
                        X.API.Notes.Search.NotesWritten.Request.GetQuery(testMode: testMode, maxResults: maxResults, paginationToken: paginationToken, noteFields: noteFields)
                    )
                }
            }

            public struct PostsEligibleForNotes: Sendable {
                let contract: X.API
                public func get(
                    testMode: Bool,
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postSelection: String? = nil,
                    postFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.SearchEligiblePostsResponse {
                    try await self.contract.notes.search.postsEligibleForNotes.get(
                        X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery(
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
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postSelection: String? = nil,
                    postFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Search.PostsEligibleForNotes.Reply.GetHeaders, X.SearchEligiblePostsResponse> {
                    try await self.contract.notes.search.postsEligibleForNotes.get(
                        X.API.Notes.Search.PostsEligibleForNotes.Request.GetQuery(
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
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public func delete() async throws(X.Failure) -> X.DeleteCommunityNotesResponse { try await self.contract.notes.delete(id: self.id).body }
            public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Notes.Reply.DeleteHeaders, X.DeleteCommunityNotesResponse> {
                try await self.contract.notes.delete(id: self.id)
            }
        }
    }
}
