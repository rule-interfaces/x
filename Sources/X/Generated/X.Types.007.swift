public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActivitySubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateActivitySubscriptionResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateActivitySubscriptionResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteActivitySubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteActivitySubscriptionResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteActivitySubscriptionResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
