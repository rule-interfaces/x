public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftPoll: Hashable, Sendable, JSON.Coded {
        public var durationMinutes: Int64
        public var options: [String]
        public var replySettings: X.CreatePostDraftPoll.ReplySettings?

        public init(durationMinutes: Int64, options: [String], replySettings: X.CreatePostDraftPoll.ReplySettings? = nil) {
            self.durationMinutes = durationMinutes
            self.options = options
            self.replySettings = replySettings
        }
    }
}

extension X.CreatePostDraftPoll.ReplySettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "following": .following
            case "mentionedUsers": .mentionedUsers
            case "subscribers": .subscribers
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .following: "following"
        case .mentionedUsers: "mentionedUsers"
        case .subscribers: "subscribers"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension X.CreatePostDraftPoll {
    public enum ReplySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case following
        case mentionedUsers
        case subscribers
        case verified
        case other(String)
    }
}
