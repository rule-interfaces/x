public import JSON
public import JSON_Macros

extension X {
    public enum StreamPostsComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(X.StreamPostsComplianceResponse.Object)
        indirect case objectValue(X.StreamPostsComplianceResponse.ObjectValue)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["data"]) { return .object(try X.StreamPostsComplianceResponse.Object.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["errors"]) { return .objectValue(try X.StreamPostsComplianceResponse.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try X.StreamPostsComplianceResponse.Object.coder.json(value)
                    case .objectValue(let value): try X.StreamPostsComplianceResponse.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.StreamPostsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: X.PostComplianceData

        public init(data: X.PostComplianceData) {
            self.data = data
        }
    }
}

extension X.StreamPostsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
