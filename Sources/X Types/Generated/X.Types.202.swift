public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    public enum StreamPostsComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case data(X.StreamPostsComplianceResponse.Data)
        indirect case errors(X.StreamPostsComplianceResponse.Errors)
        case other(JSON)
    }
}

extension X.StreamPostsComplianceResponse {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && X.has(json, ["data"]) { return .data(try X.StreamPostsComplianceResponse.Data.coder.parse(json: json)) }
                if json.isObject && X.has(json, ["errors"]) { return .errors(try X.StreamPostsComplianceResponse.Errors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .data(let value): try X.StreamPostsComplianceResponse.Data.coder.json(value)
                case .errors(let value): try X.StreamPostsComplianceResponse.Errors.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.StreamPostsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: X.PostComplianceData

        public init(data: X.PostComplianceData) {
            self.data = data
        }
    }
}

extension X.StreamPostsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
