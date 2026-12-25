public import JSON

extension X {
    public enum PostLabelData: Hashable, Sendable, JSON.Coded {
        indirect case postNoticeSchema(X.PostNoticeSchema)
        indirect case postUnviewableSchema(X.PostUnviewableSchema)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["public_tweet_notice"]) { return .postNoticeSchema(try X.PostNoticeSchema.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["public_tweet_unviewable"]) { return .postUnviewableSchema(try X.PostUnviewableSchema.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .postNoticeSchema(let value): try X.PostNoticeSchema.coder.json(value)
                    case .postUnviewableSchema(let value): try X.PostUnviewableSchema.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
