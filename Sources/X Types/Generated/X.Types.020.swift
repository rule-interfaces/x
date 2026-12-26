public import JSON
public import JSON_Macros
public import X_Types_1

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
        public var resultCount: Int32?

        public init(resultCount: Int32? = nil) {
            self.resultCount = resultCount
        }
    }
}
