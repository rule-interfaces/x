public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Articles: Sendable {
        let contract: X.API
        public var draft: X.Path.Articles.Draft { .init(contract: contract) }

        public struct Draft: Sendable {
            let contract: X.API
            public func create(contentState: X.ArticleCreateDraftContentState, title: String, coverMedia: X.ArticleCreateDraftCoverMedia? = nil) async throws(X.Failure) -> X.ArticleCreateDraftResponse
            { try await self.contract.articles.draft.create(X.API.Articles.Draft.Request.Create(contentState: contentState, title: title, coverMedia: coverMedia)).body }
            public func createReply(
                contentState: X.ArticleCreateDraftContentState,
                title: String,
                coverMedia: X.ArticleCreateDraftCoverMedia? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Articles.Draft.Reply.CreateHeaders, X.ArticleCreateDraftResponse> {
                try await self.contract.articles.draft.create(X.API.Articles.Draft.Request.Create(contentState: contentState, title: title, coverMedia: coverMedia))
            }
        }
    }
}
