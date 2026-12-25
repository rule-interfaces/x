public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
