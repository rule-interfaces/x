public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnpinListResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnpinListResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnpinListResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepostPostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RepostPostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RepostPostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnrepostPostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnrepostPostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnrepostPostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
