public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UpdateSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UpdateSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
