public import JSON
public import JSON_Macros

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
