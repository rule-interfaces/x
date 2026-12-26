public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateBlocksData: Hashable, Sendable, JSON.Coded {
        public var cashtags: [X.ArticleCreateDraftContentStateBlocksDataCashtags]?
        public var hashtags: [X.ArticleCreateDraftContentStateBlocksDataHashtags]?
        public var mentions: [X.ArticleCreateDraftContentStateBlocksDataMentions]?
        public var urls: [X.ArticleCreateDraftContentStateBlocksDataUrls]?

        public init(
            cashtags: [X.ArticleCreateDraftContentStateBlocksDataCashtags]? = nil,
            hashtags: [X.ArticleCreateDraftContentStateBlocksDataHashtags]? = nil,
            mentions: [X.ArticleCreateDraftContentStateBlocksDataMentions]? = nil,
            urls: [X.ArticleCreateDraftContentStateBlocksDataUrls]? = nil
        ) {
            self.cashtags = cashtags
            self.hashtags = hashtags
            self.mentions = mentions
            self.urls = urls
        }
    }
}
