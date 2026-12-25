public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserSourcesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ListUserSourcesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.ListUserSourcesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateUserSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateUserSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetUserSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetUserSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
