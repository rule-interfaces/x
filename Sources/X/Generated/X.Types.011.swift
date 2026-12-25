public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBotResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateBotResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateBotResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBotResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteBotResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteBotResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLiveCategoriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ListLiveCategoriesResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.ListLiveCategoriesResponse.Meta?

        public init(data: [X.ListLiveCategoriesResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.ListLiveCategoriesResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.ListLiveCategoriesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
