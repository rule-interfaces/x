public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteListsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteListsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteListsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPostToAmplifyProgramsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.AddPostToAmplifyProgramsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.AddPostToAmplifyProgramsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAmplifyProgramPostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.GetAmplifyProgramPostsResponseData]?
        public var errors: [X.Problem]?

        public init(data: [X.GetAmplifyProgramPostsResponseData]? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
