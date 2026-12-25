public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Article: Sendable {
        let contract: X.API
        let articleId: String
        public func publish() async throws(X.Failure) -> X.ArticlePublishResponse { try await self.contract.articles.publish(articleId: self.articleId).body }
        public func publishReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Articles.Reply.PublishHeaders, X.ArticlePublishResponse> {
            try await self.contract.articles.publish(articleId: self.articleId)
        }
    }
}
