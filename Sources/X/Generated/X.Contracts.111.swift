public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Amplify {
    public struct Posts: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media.Amplify {
    public var posts: X.Path.Media.Amplify.Posts { .init(contract: contract) }
}

extension X.Path.Media.Amplify.Posts {
    public func create(postId: String, programIds: [String], blockedAdvertiserIds: [String]? = nil, promotionEndsAt: String? = nil) async throws(X.Failure) -> X.AddPostToAmplifyProgramsResponse {
        try await self.contract.media.amplify.posts.create(
            XContracts2.Media.Amplify.Posts.Request.Create(postId: postId, programIds: programIds, blockedAdvertiserIds: blockedAdvertiserIds, promotionEndsAt: promotionEndsAt)
        ).body
    }

    public func createReply(
        postId: String,
        programIds: [String],
        blockedAdvertiserIds: [String]? = nil,
        promotionEndsAt: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Posts.Reply.CreateHeaders, X.AddPostToAmplifyProgramsResponse> {
        try await self.contract.media.amplify.posts.create(
            XContracts2.Media.Amplify.Posts.Request.Create(postId: postId, programIds: programIds, blockedAdvertiserIds: blockedAdvertiserIds, promotionEndsAt: promotionEndsAt)
        )
    }
}
