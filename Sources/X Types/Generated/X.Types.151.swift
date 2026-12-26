public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    public enum StreamLikesComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case data(X.StreamLikesComplianceResponse.Data)
        indirect case errors(X.StreamLikesComplianceResponse.Errors)
        case other(JSON)
    }
}

extension X.StreamLikesComplianceResponse {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && X.has(json, ["data"]) { return .data(try X.StreamLikesComplianceResponse.Data.coder.parse(json: json)) }
                if json.isObject && X.has(json, ["errors"]) { return .errors(try X.StreamLikesComplianceResponse.Errors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .data(let value): try X.StreamLikesComplianceResponse.Data.coder.json(value)
                case .errors(let value): try X.StreamLikesComplianceResponse.Errors.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.StreamLikesComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: X.LikeComplianceSchema

        public init(data: X.LikeComplianceSchema) {
            self.data = data
        }
    }
}

extension X.StreamLikesComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
