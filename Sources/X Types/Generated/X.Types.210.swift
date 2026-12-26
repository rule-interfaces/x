public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    public enum StreamLabelsComplianceResponse: Hashable, Sendable, JSON.Coded {
        indirect case data(X.StreamLabelsComplianceResponse.Data)
        indirect case errors(X.StreamLabelsComplianceResponse.Errors)
        case other(JSON)
    }
}

extension X.StreamLabelsComplianceResponse {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && X.has(json, ["data"]) { return .data(try X.StreamLabelsComplianceResponse.Data.coder.parse(json: json)) }
                if json.isObject && X.has(json, ["errors"]) { return .errors(try X.StreamLabelsComplianceResponse.Errors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .data(let value): try X.StreamLabelsComplianceResponse.Data.coder.json(value)
                case .errors(let value): try X.StreamLabelsComplianceResponse.Errors.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.StreamLabelsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: X.PostLabelData

        public init(data: X.PostLabelData) {
            self.data = data
        }
    }
}

extension X.StreamLabelsComplianceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var errors: [X.Problem]

        public init(errors: [X.Problem]) {
            self.errors = errors
        }
    }
}
