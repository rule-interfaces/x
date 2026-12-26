public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Articles {
    public struct Draft: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Articles {
    public var draft: X.Path.Articles.Draft { .init(contract: contract) }
}

extension X.Path.Articles.Draft {
    public func create(contentState: X.ArticleCreateDraftContentState, title: String, coverMedia: X.ArticleCreateDraftCoverMedia? = nil) async throws(X.Failure) -> X.ArticleCreateDraftResponse {
        try await self.contract.articles.draft.create(XContracts1.Articles.Draft.Request.Create(contentState: contentState, title: title, coverMedia: coverMedia)).body
    }

    public func createReply(
        contentState: X.ArticleCreateDraftContentState,
        title: String,
        coverMedia: X.ArticleCreateDraftCoverMedia? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Articles.Draft.Reply.CreateHeaders, X.ArticleCreateDraftResponse> {
        try await self.contract.articles.draft.create(XContracts1.Articles.Draft.Request.Create(contentState: contentState, title: title, coverMedia: coverMedia))
    }
}
