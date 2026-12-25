public import JSON
public import JSON_Macros

extension X {
    public enum StreamLikesComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(X.StreamLikesComplianceResponse.Object)
        indirect case objectValue(X.StreamLikesComplianceResponse.ObjectValue)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["data"]) { return .object(try X.StreamLikesComplianceResponse.Object.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["errors"]) { return .objectValue(try X.StreamLikesComplianceResponse.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try X.StreamLikesComplianceResponse.Object.coder.json(value)
                    case .objectValue(let value): try X.StreamLikesComplianceResponse.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.StreamLikesComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: X.LikeComplianceSchema

        public init(data: X.LikeComplianceSchema) {
            self.data = data
        }
    }
}

extension X.StreamLikesComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
