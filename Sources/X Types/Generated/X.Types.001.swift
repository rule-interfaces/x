public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeveloperAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetDeveloperAccountResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetDeveloperAccountResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
