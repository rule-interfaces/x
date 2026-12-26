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
public import X_Types
public import X_Types_1

extension XContracts2.Posts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts2.Posts.Drafts.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.GetHeaders, X.GetPostDraftsResponse>
            func create(_ request: XContracts2.Posts.Drafts.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.CreateHeaders, X.CreatePostDraftResponse>
            func delete(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Posts.Drafts.Reply.DeleteHeaders, X.DeletePostDraftResponse>
        }
    }
}

extension XContracts2.Posts.Drafts: HTTP.Interface {}

extension XContracts2.Posts.Drafts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/posts/drafts"
        HTTP.Query.form(XContracts2.Posts.Drafts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Posts.Drafts.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetPostDraftsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Posts.Drafts.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetPostDraftsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Posts.Drafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/posts/drafts"
        HTTP.Body.json(XContracts2.Posts.Drafts.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Posts.Drafts.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreatePostDraftResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Posts.Drafts.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreatePostDraftResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Posts.Drafts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/posts/drafts"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Posts.Drafts.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeletePostDraftResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Posts.Drafts.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeletePostDraftResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Posts.Drafts {
    public enum Request {}
}

extension XContracts2.Posts.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?

        public init(maxResults: Int32? = nil, paginationToken: String? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
        }
    }
}

extension XContracts2.Posts.Drafts.Request {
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
        public var replySettings: XContracts2.Posts.Drafts.Request.Create.ReplySettings?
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
            replySettings: XContracts2.Posts.Drafts.Request.Create.ReplySettings? = nil,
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

extension XContracts2.Posts.Drafts {
    public enum Reply {}
}

extension XContracts2.Posts.Drafts.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Posts.Drafts.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Posts.Drafts.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Posts.Drafts.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Posts.Drafts.Reply.GetHeaders {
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

extension XContracts2.Posts.Drafts.Request.Create.ReplySettings {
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

extension XContracts2.Posts.Drafts.Request.Create {
    public enum ReplySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case following
        case mentionedUsers
        case subscribers
        case verified
        case other(String)
    }
}

extension XContracts2.Posts.Drafts.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Posts.Drafts.Reply.CreateHeaders {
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

extension XContracts2.Posts.Drafts.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Posts.Drafts.Reply.DeleteHeaders {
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
