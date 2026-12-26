public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostDraftsResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String
        public var createdAt: String?
        public var madeWithAi: Bool?
        public var media: X.GetPostDraftsResponseDataMedia?
        public var paidPartnership: Bool?
        public var quoteTweetId: String?
        public var reply: X.GetPostDraftsResponseDataReply?
        public var thread: [X.GetPostDraftsResponseDataThread]?
        public var unsupportedContent: [X.GetPostDraftsResponseData.UnsupportedContent]?
        public var updatedAt: String?

        public init(
            id: String,
            text: String,
            createdAt: String? = nil,
            madeWithAi: Bool? = nil,
            media: X.GetPostDraftsResponseDataMedia? = nil,
            paidPartnership: Bool? = nil,
            quoteTweetId: String? = nil,
            reply: X.GetPostDraftsResponseDataReply? = nil,
            thread: [X.GetPostDraftsResponseDataThread]? = nil,
            unsupportedContent: [X.GetPostDraftsResponseData.UnsupportedContent]? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.text = text
            self.createdAt = createdAt
            self.madeWithAi = madeWithAi
            self.media = media
            self.paidPartnership = paidPartnership
            self.quoteTweetId = quoteTweetId
            self.reply = reply
            self.thread = thread
            self.unsupportedContent = unsupportedContent
            self.updatedAt = updatedAt
        }
    }
}

extension X.GetPostDraftsResponseData.UnsupportedContent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text_formatting": .textFormatting
            case "inline_media": .inlineMedia
            case "media_tags": .mediaTags
            case "possibly_sensitive": .possiblySensitive
            case "attachment": .attachment
            case "cashtag_attachment": .cashtagAttachment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textFormatting: "text_formatting"
        case .inlineMedia: "inline_media"
        case .mediaTags: "media_tags"
        case .possiblySensitive: "possibly_sensitive"
        case .attachment: "attachment"
        case .cashtagAttachment: "cashtag_attachment"
        case .other(let value): value
        }
    }
}

extension X.GetPostDraftsResponseData {
    public enum UnsupportedContent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textFormatting
        case inlineMedia
        case mediaTags
        case possiblySensitive
        case attachment
        case cashtagAttachment
        case other(String)
    }
}
