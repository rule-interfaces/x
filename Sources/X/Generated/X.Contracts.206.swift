public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Posts: Sendable {
        let contract: X.API
        public var drafts: X.Path.Posts.Drafts { .init(contract: contract) }

        public struct Drafts: Sendable {
            let contract: X.API
            public func callAsFunction(_ id: String) -> X.Path.Posts.Drafts.Item { .init(contract: contract, id: id) }
            public func get(maxResults: Int64? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetPostDraftsResponse {
                try await self.contract.posts.drafts.get(X.API.Posts.Drafts.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken)).body
            }
            public func create(
                cardUri: String? = nil,
                clip: X.CreatePostDraftClip? = nil,
                communityId: String? = nil,
                directMessageDeepLink: String? = nil,
                editOptions: X.CreatePostDraftEditOptions? = nil,
                forSuperFollowersOnly: Bool? = nil,
                geo: X.CreatePostDraftGeo? = nil,
                madeWithAi: Bool? = nil,
                media: X.CreatePostDraftMedia? = nil,
                nullcast: Bool? = nil,
                paidPartnership: Bool? = nil,
                poll: X.CreatePostDraftPoll? = nil,
                quoteTweetId: String? = nil,
                reply: X.CreatePostDraftReply? = nil,
                replySettings: X.API.Posts.Drafts.Request.Create.ReplySettings? = nil,
                shareWithFollowers: Bool? = nil,
                text: String? = nil
            ) async throws(X.Failure) -> X.CreatePostDraftResponse {
                try await self.contract.posts.drafts.create(
                    X.API.Posts.Drafts.Request.Create(
                        cardUri: cardUri,
                        clip: clip,
                        communityId: communityId,
                        directMessageDeepLink: directMessageDeepLink,
                        editOptions: editOptions,
                        forSuperFollowersOnly: forSuperFollowersOnly,
                        geo: geo,
                        madeWithAi: madeWithAi,
                        media: media,
                        nullcast: nullcast,
                        paidPartnership: paidPartnership,
                        poll: poll,
                        quoteTweetId: quoteTweetId,
                        reply: reply,
                        replySettings: replySettings,
                        shareWithFollowers: shareWithFollowers,
                        text: text
                    )
                ).body
            }
            public func getReply(maxResults: Int64? = nil, paginationToken: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.GetHeaders, X.GetPostDraftsResponse> {
                try await self.contract.posts.drafts.get(X.API.Posts.Drafts.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken))
            }
            public func createReply(
                cardUri: String? = nil,
                clip: X.CreatePostDraftClip? = nil,
                communityId: String? = nil,
                directMessageDeepLink: String? = nil,
                editOptions: X.CreatePostDraftEditOptions? = nil,
                forSuperFollowersOnly: Bool? = nil,
                geo: X.CreatePostDraftGeo? = nil,
                madeWithAi: Bool? = nil,
                media: X.CreatePostDraftMedia? = nil,
                nullcast: Bool? = nil,
                paidPartnership: Bool? = nil,
                poll: X.CreatePostDraftPoll? = nil,
                quoteTweetId: String? = nil,
                reply: X.CreatePostDraftReply? = nil,
                replySettings: X.API.Posts.Drafts.Request.Create.ReplySettings? = nil,
                shareWithFollowers: Bool? = nil,
                text: String? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.CreateHeaders, X.CreatePostDraftResponse> {
                try await self.contract.posts.drafts.create(
                    X.API.Posts.Drafts.Request.Create(
                        cardUri: cardUri,
                        clip: clip,
                        communityId: communityId,
                        directMessageDeepLink: directMessageDeepLink,
                        editOptions: editOptions,
                        forSuperFollowersOnly: forSuperFollowersOnly,
                        geo: geo,
                        madeWithAi: madeWithAi,
                        media: media,
                        nullcast: nullcast,
                        paidPartnership: paidPartnership,
                        poll: poll,
                        quoteTweetId: quoteTweetId,
                        reply: reply,
                        replySettings: replySettings,
                        shareWithFollowers: shareWithFollowers,
                        text: text
                    )
                )
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public func delete() async throws(X.Failure) -> X.DeletePostDraftResponse { try await self.contract.posts.drafts.delete(id: self.id).body }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.DeleteHeaders, X.DeletePostDraftResponse> {
                    try await self.contract.posts.drafts.delete(id: self.id)
                }
            }
        }
    }
}
