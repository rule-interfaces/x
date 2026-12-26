public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Posts {
    public struct Drafts: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Posts {
    public var drafts: X.Path.Posts.Drafts { .init(contract: contract) }
}

extension X.Path.Posts.Drafts {
    public func get(maxResults: Int32? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetPostDraftsResponse {
        try await self.contract.posts.drafts.get(XContracts2.Posts.Drafts.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken)).body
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
        replySettings: XContracts2.Posts.Drafts.Request.Create.ReplySettings? = nil,
        shareWithFollowers: Bool? = nil,
        text: String? = nil
    ) async throws(X.Failure) -> X.CreatePostDraftResponse {
        try await self.contract.posts.drafts.create(
            XContracts2.Posts.Drafts.Request.Create(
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

    public func getReply(maxResults: Int32? = nil, paginationToken: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.GetHeaders, X.GetPostDraftsResponse> {
        try await self.contract.posts.drafts.get(XContracts2.Posts.Drafts.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken))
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
        replySettings: XContracts2.Posts.Drafts.Request.Create.ReplySettings? = nil,
        shareWithFollowers: Bool? = nil,
        text: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.CreateHeaders, X.CreatePostDraftResponse> {
        try await self.contract.posts.drafts.create(
            XContracts2.Posts.Drafts.Request.Create(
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
}
