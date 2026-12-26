public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateEntities: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: X.ArticleCreateDraftContentStateEntitiesValue

        public init(key: String, value: X.ArticleCreateDraftContentStateEntitiesValue) {
            self.key = key
            self.value = value
        }
    }
}
