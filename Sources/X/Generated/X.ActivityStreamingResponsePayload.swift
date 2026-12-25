public import JSON

extension X {
    public enum ActivityStreamingResponsePayload: Hashable, Sendable, JSON.Coded {
        indirect case profileUpdateActivityResponsePayload(X.ProfileUpdateActivityResponsePayload)
        indirect case newsActivityResponsePayload(X.NewsActivityResponsePayload)
        indirect case trendActivityResponsePayload(X.TrendActivityResponsePayload)
        indirect case followActivityResponsePayload(X.FollowActivityResponsePayload)
        indirect case post(X.Post)
        indirect case postDeleteActivityResponsePayload(X.PostDeleteActivityResponsePayload)
        indirect case likeWithPostAuthor(X.LikeWithPostAuthor)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && X.has(json, ["trend_name", "location"]) { return .trendActivityResponsePayload(try X.TrendActivityResponsePayload.coder.parse(json: json)) }
                    if json.isObject && X.has(json, ["id", "author_id"]) { return .postDeleteActivityResponsePayload(try X.PostDeleteActivityResponsePayload.coder.parse(json: json)) }
                    if json.isObject { return .profileUpdateActivityResponsePayload(try X.ProfileUpdateActivityResponsePayload.coder.parse(json: json)) }
                    if json.isObject { return .newsActivityResponsePayload(try X.NewsActivityResponsePayload.coder.parse(json: json)) }
                    if json.isObject { return .followActivityResponsePayload(try X.FollowActivityResponsePayload.coder.parse(json: json)) }
                    if json.isObject { return .post(try X.Post.coder.parse(json: json)) }
                    if json.isObject { return .likeWithPostAuthor(try X.LikeWithPostAuthor.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .profileUpdateActivityResponsePayload(let value): try X.ProfileUpdateActivityResponsePayload.coder.json(value)
                    case .newsActivityResponsePayload(let value): try X.NewsActivityResponsePayload.coder.json(value)
                    case .trendActivityResponsePayload(let value): try X.TrendActivityResponsePayload.coder.json(value)
                    case .followActivityResponsePayload(let value): try X.FollowActivityResponsePayload.coder.json(value)
                    case .post(let value): try X.Post.coder.json(value)
                    case .postDeleteActivityResponsePayload(let value): try X.PostDeleteActivityResponsePayload.coder.json(value)
                    case .likeWithPostAuthor(let value): try X.LikeWithPostAuthor.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
