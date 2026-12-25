extension X.Path {
    public struct Article: Sendable {
        let contract: X.API
        let articleId: String
        public func publish() async throws(X.Failure) -> X.ArticlePublishResponse { try await self.contract.articles.publish(articleId: self.articleId) }
    }
}
