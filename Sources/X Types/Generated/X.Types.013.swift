public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentState: Hashable, Sendable, JSON.Coded {
        public var blocks: [X.ArticleCreateDraftContentStateBlocks]
        public var entities: [X.ArticleCreateDraftContentStateEntities]

        public init(blocks: [X.ArticleCreateDraftContentStateBlocks], entities: [X.ArticleCreateDraftContentStateEntities]) {
            self.blocks = blocks
            self.entities = entities
        }
    }
}
