public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSpacesByCreatorIdsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Space]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetSpacesByCreatorIdsResponse.Meta?

        public init(data: [X.Space]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetSpacesByCreatorIdsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetSpacesByCreatorIdsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
