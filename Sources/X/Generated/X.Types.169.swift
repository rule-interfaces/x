public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikePostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.LikePostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.LikePostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlikePostResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnlikePostResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnlikePostResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
