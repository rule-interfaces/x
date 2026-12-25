public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUsersBookmarkResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteUsersBookmarkResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteUsersBookmarkResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserBroadcastStateResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateUserBroadcastStateResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateUserBroadcastStateResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserBroadcastsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ListUserBroadcastsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ListUserBroadcastsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
