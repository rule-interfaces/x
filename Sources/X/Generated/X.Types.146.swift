public import JSON
public import JSON_Macros

extension X {
    public enum StreamUsersComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(X.StreamUsersComplianceResponse.Object)
        indirect case objectValue(X.StreamUsersComplianceResponse.ObjectValue)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["data"]) { return .object(try X.StreamUsersComplianceResponse.Object.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["errors"]) { return .objectValue(try X.StreamUsersComplianceResponse.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try X.StreamUsersComplianceResponse.Object.coder.json(value)
                    case .objectValue(let value): try X.StreamUsersComplianceResponse.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.StreamUsersComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: X.UserComplianceData

        public init(data: X.UserComplianceData) {
            self.data = data
        }
    }
}

extension X.StreamUsersComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
