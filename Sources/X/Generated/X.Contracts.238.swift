public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Article: Sendable {
        package let contract: XContracts.API
        package let articleId: String
    }
}

extension X.Path {
    public func article(_ articleId: String) -> X.Path.Article { .init(contract: contract, articleId: articleId) }
}

extension X.Path.Article {
    public func publish() async throws(X.Failure) -> X.ArticlePublishResponse { try await self.contract.articles.publish(articleId: self.articleId).body }

    public func publishReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Articles.Reply.PublishHeaders, X.ArticlePublishResponse> {
        try await self.contract.articles.publish(articleId: self.articleId)
    }
}
