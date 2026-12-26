public import JSON
public import X_Types_1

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
    }
}

extension X.ActivityStreamingResponsePayload {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["../event_type"] == .string("trends.new") { return .trendActivityResponsePayload(try X.TrendActivityResponsePayload.coder.parse(json: json)) }
                if json.isObject && json["../event_type"] == .string("post.delete") { return .postDeleteActivityResponsePayload(try X.PostDeleteActivityResponsePayload.coder.parse(json: json)) }
                if json.isObject
                    && (json["../event_type"] == .string("profile.update.affiliate_badge")
                        || json["../event_type"] == .string("profile.update.banner_picture")
                        || json["../event_type"] == .string("profile.update.bio")
                        || json["../event_type"] == .string("profile.update.geo")
                        || json["../event_type"] == .string("profile.update.handle")
                        || json["../event_type"] == .string("profile.update.profile_picture")
                        || json["../event_type"] == .string("profile.update.screenname")
                        || json["../event_type"] == .string("profile.update.url")
                        || json["../event_type"] == .string("profile.update.verified_badge"))
                {
                    return .profileUpdateActivityResponsePayload(try X.ProfileUpdateActivityResponsePayload.coder.parse(json: json))
                }
                if json.isObject && json["../event_type"] == .string("news.new") { return .newsActivityResponsePayload(try X.NewsActivityResponsePayload.coder.parse(json: json)) }
                if json.isObject
                    && (json["../event_type"] == .string("follow.follow")
                        || json["../event_type"] == .string("follow.unfollow")
                        || json["../event_type"] == .string("subscriptions.subscribe")
                        || json["../event_type"] == .string("subscriptions.unsubscribe"))
                {
                    return .followActivityResponsePayload(try X.FollowActivityResponsePayload.coder.parse(json: json))
                }
                if json.isObject
                    && (json["../event_type"] == .string("post.create")
                        || json["../event_type"] == .string("post.mention.create")
                        || json["../event_type"] == .string("post.quote.create")
                        || json["../event_type"] == .string("post.reply.create")
                        || json["../event_type"] == .string("post.repost.create"))
                {
                    return .post(try X.Post.coder.parse(json: json))
                }
                if json.isObject && json["../event_type"] == .string("like.create") { return .likeWithPostAuthor(try X.LikeWithPostAuthor.coder.parse(json: json)) }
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
