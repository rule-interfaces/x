public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMediaInLibraryResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateMediaInLibraryResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateMediaInLibraryResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveMediaFromLibraryResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RemoveMediaFromLibraryResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RemoveMediaFromLibraryResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
