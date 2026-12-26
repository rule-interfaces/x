public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticlePublishResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ArticlePublishResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ArticlePublishResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateBotTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RotateBotTokenResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RotateBotTokenResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
