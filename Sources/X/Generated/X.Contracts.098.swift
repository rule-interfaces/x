import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Posts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Posts.Drafts.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.GetHeaders, X.GetPostDraftsResponse>
            func create(_ request: X.API.Posts.Drafts.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.CreateHeaders, X.CreatePostDraftResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Posts.Drafts.Reply.DeleteHeaders, X.DeletePostDraftResponse>
        }
    }
}

extension X.API.Posts.Drafts: HTTP.Interface {}

extension X.API.Posts.Drafts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/posts/drafts"
        HTTP.Query.form(X.API.Posts.Drafts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Posts.Drafts.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetPostDraftsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Posts.Drafts.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetPostDraftsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Posts.Drafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/posts/drafts"
        HTTP.Body.json(X.API.Posts.Drafts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Posts.Drafts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreatePostDraftResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Posts.Drafts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreatePostDraftResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Posts.Drafts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/posts/drafts"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Posts.Drafts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeletePostDraftResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Posts.Drafts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeletePostDraftResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Posts.Drafts {
    public enum Request {}
}

extension X.API.Posts.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}

extension X.API.Posts.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cardUri: String?
        public var clip: X.CreatePostDraftClip?
        public var communityId: String?
        public var directMessageDeepLink: String?
        public var editOptions: X.CreatePostDraftEditOptions?
        public var forSuperFollowersOnly: Bool?
        public var geo: X.CreatePostDraftGeo?
        public var madeWithAi: Bool?
        public var media: X.CreatePostDraftMedia?
        public var nullcast: Bool?
        public var paidPartnership: Bool?
        public var poll: X.CreatePostDraftPoll?
        public var quoteTweetId: String?
        public var reply: X.CreatePostDraftReply?
        public var replySettings: X.API.Posts.Drafts.Request.Create.ReplySettings?
        public var shareWithFollowers: Bool?
        public var text: String?

        public init(
            cardUri: String? = nil,
            clip: X.CreatePostDraftClip? = nil,
            communityId: String? = nil,
            directMessageDeepLink: String? = nil,
            editOptions: X.CreatePostDraftEditOptions? = nil,
            forSuperFollowersOnly: Bool? = nil,
            geo: X.CreatePostDraftGeo? = nil,
            madeWithAi: Bool? = nil,
            media: X.CreatePostDraftMedia? = nil,
            nullcast: Bool? = nil,
            paidPartnership: Bool? = nil,
            poll: X.CreatePostDraftPoll? = nil,
            quoteTweetId: String? = nil,
            reply: X.CreatePostDraftReply? = nil,
            replySettings: X.API.Posts.Drafts.Request.Create.ReplySettings? = nil,
            shareWithFollowers: Bool? = nil,
            text: String? = nil
        ) {
            self.cardUri = cardUri
            self.clip = clip
            self.communityId = communityId
            self.directMessageDeepLink = directMessageDeepLink
            self.editOptions = editOptions
            self.forSuperFollowersOnly = forSuperFollowersOnly
            self.geo = geo
            self.madeWithAi = madeWithAi
            self.media = media
            self.nullcast = nullcast
            self.paidPartnership = paidPartnership
            self.poll = poll
            self.quoteTweetId = quoteTweetId
            self.reply = reply
            self.replySettings = replySettings
            self.shareWithFollowers = shareWithFollowers
            self.text = text
        }
    }
}

extension X.API.Posts.Drafts {
    public enum Reply {}
}

extension X.API.Posts.Drafts.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Posts.Drafts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Posts.Drafts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Posts.Drafts.Request.Create {
    public enum ReplySettings: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case following
        case mentionedUsers
        case subscribers
        case verified
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .following: "following"
            case .mentionedUsers: "mentionedUsers"
            case .subscribers: "subscribers"
            case .verified: "verified"
            case .other(let value): value
            }
        }
    }
}
