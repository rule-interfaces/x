public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.FollowUserResponseData?
        public var errors: [X.Problem]?

        public init(data: X.FollowUserResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfollowUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnfollowUserResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnfollowUserResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
