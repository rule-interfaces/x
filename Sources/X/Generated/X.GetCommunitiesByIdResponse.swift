public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommunitiesByIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Community?
        public var errors: [X.Problem]?

        public init(data: X.Community? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
