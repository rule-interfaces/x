public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateListsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateListsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateListsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListsByIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.List?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?

        public init(data: X.List? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateListsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateListsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateListsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
