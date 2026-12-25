public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
