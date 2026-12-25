public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowListResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.FollowListResponseData?
        public var errors: [X.Problem]?

        public init(data: X.FollowListResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowListResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnfollowListResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnfollowListResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
