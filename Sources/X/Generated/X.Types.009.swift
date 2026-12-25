public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateBotTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RotateBotTokenResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RotateBotTokenResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeBotTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.RevokeBotTokenResponseData?
        public var errors: [X.Problem]?

        public init(data: X.RevokeBotTokenResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
