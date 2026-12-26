public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var group: XContracts1.Chat.Conversations.Group { get }
            var adminRequests: XContracts1.Chat.Conversations.AdminRequests { get }
            var adminSettings: XContracts1.Chat.Conversations.AdminSettings { get }
            var admins: XContracts1.Chat.Conversations.Admins { get }
            var archive: XContracts1.Chat.Conversations.Archive { get }
            var events: XContracts1.Chat.Conversations.Events { get }
            var invite: XContracts1.Chat.Conversations.Invite { get }
            var invites: XContracts1.Chat.Conversations.Invites { get }
            var joinRequests: XContracts1.Chat.Conversations.JoinRequests { get }
            var keys: XContracts1.Chat.Conversations.Keys { get }
            var members: XContracts1.Chat.Conversations.Members { get }
            var messageTtl: XContracts1.Chat.Conversations.MessageTtl { get }
            var messages: XContracts1.Chat.Conversations.Messages { get }
            var pinnedMessages: XContracts1.Chat.Conversations.PinnedMessages { get }
            var screenCapture: XContracts1.Chat.Conversations.ScreenCapture { get }
            func get(
                _ query: XContracts1.Chat.Conversations.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.GetQueryHeaders, X.GetChatConversationsResponse>
            func get(
                id: String,
                _ query: XContracts1.Chat.Conversations.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.GetIdHeaders, X.GetChatConversationResponse>
            func replace(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.ReplaceHeaders, X.UpdateChatGroupResponse>
            func delete(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Delete
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.DeleteHeaders, X.DeleteChatConversationLegacyResponse>
            func deleteId(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.DeleteId
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.DeleteIdHeaders, X.DeleteChatConversationResponse>
            func mute(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Mute
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.MuteHeaders, X.MuteChatConversationResponse>
            func read(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Read
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.ReadHeaders, X.MarkChatConversationReadResponse>
            func typing(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.TypingHeaders, X.SendChatTypingIndicatorResponse>
            func unarchive(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Unarchive
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnarchiveHeaders, X.UnarchiveChatConversationResponse>
            func unmute(
                id: String,
                _ request: XContracts1.Chat.Conversations.Request.Unmute
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnmuteHeaders, X.UnmuteChatConversationResponse>
            func unread(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnreadHeaders, X.MarkChatConversationUnreadResponse>
        }
    }
}

extension XContracts1.Chat.Conversations: HTTP.Interface {}

extension XContracts1.Chat.Conversations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        HTTP.Query.form(XContracts1.Chat.Conversations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetChatConversationsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetChatConversationsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        HTTP.Query.form(XContracts1.Chat.Conversations.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateChatGroupResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateChatGroupResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/chat/conversations"
        \.id
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.DeleteChatConversationLegacyResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.DeleteChatConversationLegacyResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.DeleteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "delete"
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.DeleteId.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.DeleteIdHeaders>, HTTP.Reply.JSON<X.DeleteChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.DeleteIdHeaders.self), HTTP.Reply.JSON(X.DeleteChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Mute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "mute"
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Mute.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.MuteHeaders>, HTTP.Reply.JSON<X.MuteChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.MuteHeaders.self), HTTP.Reply.JSON(X.MuteChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "read"
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Read.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.ReadHeaders>, HTTP.Reply.JSON<X.MarkChatConversationReadResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.ReadHeaders.self), HTTP.Reply.JSON(X.MarkChatConversationReadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Typing: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "typing"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.TypingHeaders>, HTTP.Reply.JSON<X.SendChatTypingIndicatorResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.TypingHeaders.self), HTTP.Reply.JSON(X.SendChatTypingIndicatorResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unarchive"
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Unarchive.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.UnarchiveHeaders>, HTTP.Reply.JSON<X.UnarchiveChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.UnarchiveHeaders.self), HTTP.Reply.JSON(X.UnarchiveChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Unmute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unmute"
        HTTP.Body.json(XContracts1.Chat.Conversations.Request.Unmute.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.UnmuteHeaders>, HTTP.Reply.JSON<X.UnmuteChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.UnmuteHeaders.self), HTTP.Reply.JSON(X.UnmuteChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Unread: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unread"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Reply.UnreadHeaders>, HTTP.Reply.JSON<X.MarkChatConversationUnreadResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Reply.UnreadHeaders.self), HTTP.Reply.JSON(X.MarkChatConversationUnreadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int32?
        public var paginationToken: String?
        public var unreadOnly: Bool?
        public var type: XContracts1.Chat.Conversations.Request.GetQuery.TypeValue?
        public var isArchived: Bool?
        public var isMuted: Bool?
        public var participantIds: X.Joined<String>?
        public var participantQuery: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("chat_conversation.fields")
        public var chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.ChatConversationFields>?
        public var expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.UserFields>?

        public init(
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            unreadOnly: Bool? = nil,
            type: XContracts1.Chat.Conversations.Request.GetQuery.TypeValue? = nil,
            isArchived: Bool? = nil,
            isMuted: Bool? = nil,
            participantIds: X.Joined<String>? = nil,
            participantQuery: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.ChatConversationFields>? = nil,
            expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetQuery.UserFields>? = nil
        ) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.unreadOnly = unreadOnly
            self.type = type
            self.isArchived = isArchived
            self.isMuted = isMuted
            self.participantIds = participantIds
            self.participantQuery = participantQuery
            self.startTime = startTime
            self.endTime = endTime
            self.chatConversationFields = chatConversationFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_conversation.fields")
        public var chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>?
        public var expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.UserFields>?

        public init(
            chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
            expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
        ) {
            self.chatConversationFields = chatConversationFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conversationKeyVersion: String
        public var modifiedFields: [XContracts1.Chat.Conversations.Request.Replace.ModifiedFields]
        public var actionSignatures: [X.UpdateChatGroupActionSignatures]?
        public var base64EncodedKeyRotation: String?
        public var conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]?
        public var groupAvatarUrl: String?
        public var groupDescription: String?
        public var groupName: String?
        public var rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]?

        public init(
            conversationKeyVersion: String,
            modifiedFields: [XContracts1.Chat.Conversations.Request.Replace.ModifiedFields],
            actionSignatures: [X.UpdateChatGroupActionSignatures]? = nil,
            base64EncodedKeyRotation: String? = nil,
            conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]? = nil,
            groupAvatarUrl: String? = nil,
            groupDescription: String? = nil,
            groupName: String? = nil,
            rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]? = nil
        ) {
            self.conversationKeyVersion = conversationKeyVersion
            self.modifiedFields = modifiedFields
            self.actionSignatures = actionSignatures
            self.base64EncodedKeyRotation = base64EncodedKeyRotation
            self.conversationParticipantKeys = conversationParticipantKeys
            self.groupAvatarUrl = groupAvatarUrl
            self.groupDescription = groupDescription
            self.groupName = groupName
            self.rotatedPmkBundle = rotatedPmkBundle
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]?

        public init(actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteId: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatConversationActionSignatures]?

        public init(actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mute: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.MuteChatConversationActionSignatures]?

        public init(actionSignatures: [X.MuteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.MarkChatConversationReadActionSignatures]?

        public init(actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnarchiveChatConversationActionSignatures]?

        public init(actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unmute: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnmuteChatConversationActionSignatures]?

        public init(actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct DeleteIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct MuteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct ReadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct TypingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct UnmuteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Reply {
    public struct UnreadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetQuery.ChatConversationFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct
        case group
    }
}

extension XContracts1.Chat.Conversations.Request.GetQuery {
    public enum ChatConversationFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminSettings = "admin_settings"
        case createdAt = "created_at"
        case groupAvatarUrl = "group_avatar_url"
        case groupDescription = "group_description"
        case groupDescriptionKeyVersion = "group_description_key_version"
        case groupName = "group_name"
        case id
        case invite
        case isArchived = "is_archived"
        case isMuted = "is_muted"
        case lastReadEventId = "last_read_event_id"
        case messageTtlMs = "message_ttl_ms"
        case newestEventId = "newest_event_id"
        case pendingMemberIds = "pending_member_ids"
        case screenCaptureBlockingEnabled = "screen_capture_blocking_enabled"
        case screenCaptureDetectionEnabled = "screen_capture_detection_enabled"
        case type
        case unread
        case updatedAt = "updated_at"
    }
}

extension XContracts1.Chat.Conversations.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminIds = "admin_ids"
        case memberIds = "member_ids"
        case participantIds = "participant_ids"
    }
}

extension XContracts1.Chat.Conversations.Request.GetQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case activeFollowerCount = "active_follower_count"
        case confirmedEmail = "confirmed_email"
        case connectionStatus = "connection_status"
        case createdAt = "created_at"
        case description
        case entities
        case id
        case isIdentityVerified = "is_identity_verified"
        case location
        case name
        case orgOnly = "org_only"
        case parody
        case profileBannerUrl = "profile_banner_url"
        case profileImageUrl = "profile_image_url"
        case protected
        case publicMetrics = "public_metrics"
        case receivesYourChat = "receives_your_chat"
        case receivesYourDm = "receives_your_dm"
        case subscriberCount = "subscriber_count"
        case subscribesToYou = "subscribes_to_you"
        case subscription
        case subscriptionType = "subscription_type"
        case url
        case username
        case verified
        case verifiedFollowersCount = "verified_followers_count"
        case verifiedType = "verified_type"
        case withheld
    }
}

extension XContracts1.Chat.Conversations.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.GetQueryHeaders {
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

extension XContracts1.Chat.Conversations.Request.GetIdQuery.ChatConversationFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetIdQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetIdQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Request.GetIdQuery {
    public enum ChatConversationFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminSettings = "admin_settings"
        case createdAt = "created_at"
        case groupAvatarUrl = "group_avatar_url"
        case groupDescription = "group_description"
        case groupDescriptionKeyVersion = "group_description_key_version"
        case groupName = "group_name"
        case id
        case invite
        case isArchived = "is_archived"
        case isMuted = "is_muted"
        case lastReadEventId = "last_read_event_id"
        case messageTtlMs = "message_ttl_ms"
        case newestEventId = "newest_event_id"
        case pendingMemberIds = "pending_member_ids"
        case screenCaptureBlockingEnabled = "screen_capture_blocking_enabled"
        case screenCaptureDetectionEnabled = "screen_capture_detection_enabled"
        case type
        case unread
        case updatedAt = "updated_at"
    }
}

extension XContracts1.Chat.Conversations.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminIds = "admin_ids"
        case memberIds = "member_ids"
        case participantIds = "participant_ids"
    }
}

extension XContracts1.Chat.Conversations.Request.GetIdQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case activeFollowerCount = "active_follower_count"
        case confirmedEmail = "confirmed_email"
        case connectionStatus = "connection_status"
        case createdAt = "created_at"
        case description
        case entities
        case id
        case isIdentityVerified = "is_identity_verified"
        case location
        case name
        case orgOnly = "org_only"
        case parody
        case profileBannerUrl = "profile_banner_url"
        case profileImageUrl = "profile_image_url"
        case protected
        case publicMetrics = "public_metrics"
        case receivesYourChat = "receives_your_chat"
        case receivesYourDm = "receives_your_dm"
        case subscriberCount = "subscriber_count"
        case subscribesToYou = "subscribes_to_you"
        case subscription
        case subscriptionType = "subscription_type"
        case url
        case username
        case verified
        case verifiedFollowersCount = "verified_followers_count"
        case verifiedType = "verified_type"
        case withheld
    }
}

extension XContracts1.Chat.Conversations.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.GetIdHeaders {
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

extension XContracts1.Chat.Conversations.Request.Replace.ModifiedFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group_name": .groupName
            case "group_avatar_url": .groupAvatarUrl
            case "group_description": .groupDescription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupName: "group_name"
        case .groupAvatarUrl: "group_avatar_url"
        case .groupDescription: "group_description"
        case .other(let value): value
        }
    }
}

extension XContracts1.Chat.Conversations.Request.Replace {
    public enum ModifiedFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupName
        case groupAvatarUrl
        case groupDescription
        case other(String)
    }
}

extension XContracts1.Chat.Conversations.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.ReplaceHeaders {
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

extension XContracts1.Chat.Conversations.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.DeleteHeaders {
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

extension XContracts1.Chat.Conversations.Reply.DeleteIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.DeleteIdHeaders {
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

extension XContracts1.Chat.Conversations.Reply.MuteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.MuteHeaders {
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

extension XContracts1.Chat.Conversations.Reply.ReadHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.ReadHeaders {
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

extension XContracts1.Chat.Conversations.Reply.TypingHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.TypingHeaders {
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

extension XContracts1.Chat.Conversations.Reply.UnarchiveHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.UnarchiveHeaders {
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

extension XContracts1.Chat.Conversations.Reply.UnmuteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.UnmuteHeaders {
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

extension XContracts1.Chat.Conversations.Reply.UnreadHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Reply.UnreadHeaders {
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
