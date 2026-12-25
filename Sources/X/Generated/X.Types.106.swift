public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCommunityNotesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateCommunityNotesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateCommunityNotesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCommunityNotesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteCommunityNotesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteCommunityNotesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
