public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    public enum StreamUsersComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case data(X.StreamUsersComplianceResponse.Data)
        indirect case errors(X.StreamUsersComplianceResponse.Errors)
        case other(JSON)
    }
}

extension X.StreamUsersComplianceResponse {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && X.has(json, ["data"]) { return .data(try X.StreamUsersComplianceResponse.Data.coder.parse(json: json)) }
                if json.isObject && X.has(json, ["errors"]) { return .errors(try X.StreamUsersComplianceResponse.Errors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .data(let value): try X.StreamUsersComplianceResponse.Data.coder.json(value)
                case .errors(let value): try X.StreamUsersComplianceResponse.Errors.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.StreamUsersComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: X.UserComplianceData

        public init(data: X.UserComplianceData) {
            self.data = data
        }
    }
}

extension X.StreamUsersComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
