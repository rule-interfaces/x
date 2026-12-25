public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdBlockResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UsersIdBlockResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UsersIdBlockResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersIdUnblockResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UsersIdUnblockResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UsersIdUnblockResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
