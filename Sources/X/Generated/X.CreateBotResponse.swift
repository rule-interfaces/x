public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBotResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateBotResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateBotResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
