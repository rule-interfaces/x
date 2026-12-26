public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateSourceResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateSourceResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
