public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsageResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Usage?
        public var errors: [X.Problem]?

        public init(data: X.Usage? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
