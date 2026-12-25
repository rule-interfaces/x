public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesAdd: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var tag: String?

        public init(value: String, tag: String? = nil) {
            self.value = value
            self.tag = tag
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesDelete: Hashable, Sendable, JSON.Coded {
        public var ids: [X.UpdateRulesDelete.Ids]?
        public var values: [String]?

        public init(ids: [X.UpdateRulesDelete.Ids]? = nil, values: [String]? = nil) {
            self.ids = ids
            self.values = values
        }
    }
}

extension X.UpdateRulesDelete {
    public enum Ids: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
