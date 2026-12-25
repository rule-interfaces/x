public import JSON

extension X {
    public enum PostComplianceData: Hashable, Sendable, JSON.Coded {
        indirect case postDeleteComplianceSchema(X.PostDeleteComplianceSchema)
        indirect case postWithheldComplianceSchema(X.PostWithheldComplianceSchema)
        indirect case postDropComplianceSchema(X.PostDropComplianceSchema)
        indirect case postUndropComplianceSchema(X.PostUndropComplianceSchema)
        indirect case postEditComplianceSchema(X.PostEditComplianceSchema)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["delete"]) { return .postDeleteComplianceSchema(try X.PostDeleteComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["withheld"]) { return .postWithheldComplianceSchema(try X.PostWithheldComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["drop"]) { return .postDropComplianceSchema(try X.PostDropComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["undrop"]) { return .postUndropComplianceSchema(try X.PostUndropComplianceSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["tweet_edit"]) { return .postEditComplianceSchema(try X.PostEditComplianceSchema.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .postDeleteComplianceSchema(let value): try X.PostDeleteComplianceSchema.coder.json(value)
                    case .postWithheldComplianceSchema(let value): try X.PostWithheldComplianceSchema.coder.json(value)
                    case .postDropComplianceSchema(let value): try X.PostDropComplianceSchema.coder.json(value)
                    case .postUndropComplianceSchema(let value): try X.PostUndropComplianceSchema.coder.json(value)
                    case .postEditComplianceSchema(let value): try X.PostEditComplianceSchema.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
