public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var article: JSON?
        public var articleTitle: JSON?
        public var attachments: X.PostAttachments?
        public var authorId: String?
        public var cardUri: String?
        public var communityId: String?
        public var contextAnnotations: [X.Post.ContextAnnotations]?
        public var conversationId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var displayTextRange: [Int64]?
        public var editControls: X.PostEditControls?
        public var editHistoryPostIds: [String]?
        public var entities: X.PostEntities?
        public var geo: X.PostGeo?
        public var id: String?
        public var inReplyToUserId: String?
        public var lang: String?
        public var matchedMediaNotes: [X.Post.MatchedMediaNotes]?
        public var mediaMetadata: [X.Post.MediaMetadata]?
        public var nonPublicMetrics: JSON?
        public var notePost: X.PostNotePost?
        public var noteRequestSuggestions: [X.Post.NoteRequestSuggestions]?
        public var organicMetrics: JSON?
        public var paidPartnership: Bool?
        public var possiblySensitive: Bool?
        public var promotedMetrics: JSON?
        public var publicMetrics: X.PostPublicMetrics?
        public var referencedPosts: [X.Post.ReferencedPosts]?
        public var replySettings: String?
        public var scopes: X.PostScopes?
        public var source: String?
        public var suggestedSourceLinks: [String]?
        public var suggestedSourceLinksWithCounts: [X.Post.SuggestedSourceLinksWithCounts]?
        public var text: String?
        public var username: String?
        public var withheld: X.PostWithheld?

        public init(
            article: JSON? = nil,
            articleTitle: JSON? = nil,
            attachments: X.PostAttachments? = nil,
            authorId: String? = nil,
            cardUri: String? = nil,
            communityId: String? = nil,
            contextAnnotations: [X.Post.ContextAnnotations]? = nil,
            conversationId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayTextRange: [Int64]? = nil,
            editControls: X.PostEditControls? = nil,
            editHistoryPostIds: [String]? = nil,
            entities: X.PostEntities? = nil,
            geo: X.PostGeo? = nil,
            id: String? = nil,
            inReplyToUserId: String? = nil,
            lang: String? = nil,
            matchedMediaNotes: [X.Post.MatchedMediaNotes]? = nil,
            mediaMetadata: [X.Post.MediaMetadata]? = nil,
            nonPublicMetrics: JSON? = nil,
            notePost: X.PostNotePost? = nil,
            noteRequestSuggestions: [X.Post.NoteRequestSuggestions]? = nil,
            organicMetrics: JSON? = nil,
            paidPartnership: Bool? = nil,
            possiblySensitive: Bool? = nil,
            promotedMetrics: JSON? = nil,
            publicMetrics: X.PostPublicMetrics? = nil,
            referencedPosts: [X.Post.ReferencedPosts]? = nil,
            replySettings: String? = nil,
            scopes: X.PostScopes? = nil,
            source: String? = nil,
            suggestedSourceLinks: [String]? = nil,
            suggestedSourceLinksWithCounts: [X.Post.SuggestedSourceLinksWithCounts]? = nil,
            text: String? = nil,
            username: String? = nil,
            withheld: X.PostWithheld? = nil
        ) {
            self.article = article
            self.articleTitle = articleTitle
            self.attachments = attachments
            self.authorId = authorId
            self.cardUri = cardUri
            self.communityId = communityId
            self.contextAnnotations = contextAnnotations
            self.conversationId = conversationId
            self.createdAt = createdAt
            self.displayTextRange = displayTextRange
            self.editControls = editControls
            self.editHistoryPostIds = editHistoryPostIds
            self.entities = entities
            self.geo = geo
            self.id = id
            self.inReplyToUserId = inReplyToUserId
            self.lang = lang
            self.matchedMediaNotes = matchedMediaNotes
            self.mediaMetadata = mediaMetadata
            self.nonPublicMetrics = nonPublicMetrics
            self.notePost = notePost
            self.noteRequestSuggestions = noteRequestSuggestions
            self.organicMetrics = organicMetrics
            self.paidPartnership = paidPartnership
            self.possiblySensitive = possiblySensitive
            self.promotedMetrics = promotedMetrics
            self.publicMetrics = publicMetrics
            self.referencedPosts = referencedPosts
            self.replySettings = replySettings
            self.scopes = scopes
            self.source = source
            self.suggestedSourceLinks = suggestedSourceLinks
            self.suggestedSourceLinksWithCounts = suggestedSourceLinksWithCounts
            self.text = text
            self.username = username
            self.withheld = withheld
        }
    }
}

extension X.Post.ContextAnnotations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?

        public init(description: String? = nil, id: String? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension X.Post.ContextAnnotations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?

        public init(description: String? = nil, id: String? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension X.Post.ReferencedPosts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "retweeted": .retweeted
            case "quoted": .quoted
            case "replied_to": .repliedTo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retweeted: "retweeted"
        case .quoted: "quoted"
        case .repliedTo: "replied_to"
        case .other(let value): value
        }
    }
}

extension X.Post.ReferencedPosts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retweeted
        case quoted
        case repliedTo
        case other(String)
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextAnnotations: Hashable, Sendable, JSON.Coded {
        public var domain: X.Post.ContextAnnotations.Domain
        public var entity: X.Post.ContextAnnotations.Entity

        public init(domain: X.Post.ContextAnnotations.Domain, entity: X.Post.ContextAnnotations.Entity) {
            self.domain = domain
            self.entity = entity
        }
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchedMediaNotes: Hashable, Sendable, JSON.Coded {
        public var matchStatus: String?
        public var noteId: String?

        public init(matchStatus: String? = nil, noteId: String? = nil) {
            self.matchStatus = matchStatus
            self.noteId = noteId
        }
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaMetadata: Hashable, Sendable, JSON.Coded {
        public var altText: String?
        public var description: String?
        public var mediaKey: String?
        public var title: String?

        public init(altText: String? = nil, description: String? = nil, mediaKey: String? = nil, title: String? = nil) {
            self.altText = altText
            self.description = description
            self.mediaKey = mediaKey
            self.title = title
        }
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteRequestSuggestions: Hashable, Sendable, JSON.Coded {
        public var sourceLink: String?
        public var suggestion: String?
        public var suggestionId: String?

        public init(sourceLink: String? = nil, suggestion: String? = nil, suggestionId: String? = nil) {
            self.sourceLink = sourceLink
            self.suggestion = suggestion
            self.suggestionId = suggestionId
        }
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedPosts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: X.Post.ReferencedPosts.TypeValue

        public init(id: String, type: X.Post.ReferencedPosts.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension X.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestedSourceLinksWithCounts: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var url: String?

        public init(count: Int64? = nil, url: String? = nil) {
            self.count = count
            self.url = url
        }
    }
}
