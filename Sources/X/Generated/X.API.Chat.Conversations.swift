import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var group: X.API.Chat.Conversations.Group { get }
            var adminRequests: X.API.Chat.Conversations.AdminRequests { get }
            var adminSettings: X.API.Chat.Conversations.AdminSettings { get }
            var admins: X.API.Chat.Conversations.Admins { get }
            var archive: X.API.Chat.Conversations.Archive { get }
            var events: X.API.Chat.Conversations.Events { get }
            var invite: X.API.Chat.Conversations.Invite { get }
            var invites: X.API.Chat.Conversations.Invites { get }
            var joinRequests: X.API.Chat.Conversations.JoinRequests { get }
            var keys: X.API.Chat.Conversations.Keys { get }
            var members: X.API.Chat.Conversations.Members { get }
            var messageTtl: X.API.Chat.Conversations.MessageTtl { get }
            var messages: X.API.Chat.Conversations.Messages { get }
            var pinnedMessages: X.API.Chat.Conversations.PinnedMessages { get }
            var screenCapture: X.API.Chat.Conversations.ScreenCapture { get }
            func get(_ query: X.API.Chat.Conversations.Request.GetQueryQuery) async throws(X.Failure) -> X.GetChatConversationsResponse
            func get(id: String, _ query: X.API.Chat.Conversations.Request.GetIdQuery) async throws(X.Failure) -> X.GetChatConversationResponse
            func replace(id: String, _ request: X.API.Chat.Conversations.Request.Replace) async throws(X.Failure) -> X.UpdateChatGroupResponse
            func delete(id: String, _ request: X.API.Chat.Conversations.Request.Delete) async throws(X.Failure) -> X.DeleteChatConversationLegacyResponse
            func deleteId(id: String, _ request: X.API.Chat.Conversations.Request.DeleteId) async throws(X.Failure) -> X.DeleteChatConversationResponse
            func mute(id: String, _ request: X.API.Chat.Conversations.Request.Mute) async throws(X.Failure) -> X.MuteChatConversationResponse
            func read(id: String, _ request: X.API.Chat.Conversations.Request.Read) async throws(X.Failure) -> X.MarkChatConversationReadResponse
            func typing(id: String) async throws(X.Failure) -> X.SendChatTypingIndicatorResponse
            func unarchive(id: String, _ request: X.API.Chat.Conversations.Request.Unarchive) async throws(X.Failure) -> X.UnarchiveChatConversationResponse
            func unmute(id: String, _ request: X.API.Chat.Conversations.Request.Unmute) async throws(X.Failure) -> X.UnmuteChatConversationResponse
            func unread(id: String) async throws(X.Failure) -> X.MarkChatConversationUnreadResponse
        }
    }
}

extension X.API.Chat.Conversations: HTTP.Interface {}

extension X.API.Chat.Conversations.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        HTTP.Query.form(X.API.Chat.Conversations.Request.GetQueryQuery.self)
    }
}

extension X.API.Chat.Conversations.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        HTTP.Query.form(X.API.Chat.Conversations.Request.GetIdQuery.self)
    }
}

extension X.API.Chat.Conversations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        HTTP.Body.json(X.API.Chat.Conversations.Request.Replace.self)
    }
}

extension X.API.Chat.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/chat/conversations"
        \.id
        HTTP.Body.json(X.API.Chat.Conversations.Request.Delete.self)
    }
}

extension X.API.Chat.Conversations.DeleteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "delete"
        HTTP.Body.json(X.API.Chat.Conversations.Request.DeleteId.self)
    }
}

extension X.API.Chat.Conversations.Mute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "mute"
        HTTP.Body.json(X.API.Chat.Conversations.Request.Mute.self)
    }
}

extension X.API.Chat.Conversations.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "read"
        HTTP.Body.json(X.API.Chat.Conversations.Request.Read.self)
    }
}

extension X.API.Chat.Conversations.Typing: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "typing"
    }
}

extension X.API.Chat.Conversations.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unarchive"
        HTTP.Body.json(X.API.Chat.Conversations.Request.Unarchive.self)
    }
}

extension X.API.Chat.Conversations.Unmute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unmute"
        HTTP.Body.json(X.API.Chat.Conversations.Request.Unmute.self)
    }
}

extension X.API.Chat.Conversations.Unread: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "unread"
    }
}

extension X.API.Chat.Conversations {
    public enum Request {}
}

extension X.API.Chat.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        public var unreadOnly: Bool?
        public var type: X.API.Chat.Conversations.Request.GetQueryQuery.TypeValue?
        public var isArchived: Bool?
        public var isMuted: Bool?
        public var participantIds: X.Joined<String>?
        public var participantQuery: String?
        public var startTime: String?
        public var endTime: String?
        @Named("chat_conversation.fields")
        public var chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.ChatConversationFields>?
        public var expansions: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.UserFields>?

        public init(
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            unreadOnly: Bool? = nil,
            type: X.API.Chat.Conversations.Request.GetQueryQuery.TypeValue? = nil,
            isArchived: Bool? = nil,
            isMuted: Bool? = nil,
            participantIds: X.Joined<String>? = nil,
            participantQuery: String? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.ChatConversationFields>? = nil,
            expansions: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.UserFields>? = nil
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

    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_conversation.fields")
        public var chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>?
        public var expansions: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.Expansions>?
        @Named("user.fields")
        public var userFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.UserFields>?

        public init(
            chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
            expansions: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
        ) {
            self.chatConversationFields = chatConversationFields
            self.expansions = expansions
            self.userFields = userFields
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conversationKeyVersion: String
        public var modifiedFields: [X.API.Chat.Conversations.Request.Replace.ModifiedFields]
        public var actionSignatures: [X.UpdateChatGroupActionSignatures]?
        public var base64EncodedKeyRotation: String?
        public var conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]?
        public var groupAvatarUrl: String?
        public var groupDescription: String?
        public var groupName: String?
        public var rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]?

        public init(
            conversationKeyVersion: String,
            modifiedFields: [X.API.Chat.Conversations.Request.Replace.ModifiedFields],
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

    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]?

        public init(actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteId: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatConversationActionSignatures]?

        public init(actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Mute: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.MuteChatConversationActionSignatures]?

        public init(actionSignatures: [X.MuteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.MarkChatConversationReadActionSignatures]?

        public init(actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnarchiveChatConversationActionSignatures]?

        public init(actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Unmute: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnmuteChatConversationActionSignatures]?

        public init(actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension X.API.Chat.Conversations.Request.GetQueryQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded {
        case direct
        case group
    }
}

extension X.API.Chat.Conversations.Request.GetQueryQuery {
    public enum ChatConversationFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Chat.Conversations.Request.GetQueryQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case adminIds = "admin_ids"
        case memberIds = "member_ids"
        case participantIds = "participant_ids"
    }
}

extension X.API.Chat.Conversations.Request.GetQueryQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Chat.Conversations.Request.GetIdQuery {
    public enum ChatConversationFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Chat.Conversations.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded {
        case adminIds = "admin_ids"
        case memberIds = "member_ids"
        case participantIds = "participant_ids"
    }
}

extension X.API.Chat.Conversations.Request.GetIdQuery {
    public enum UserFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Chat.Conversations.Request.Replace {
    public enum ModifiedFields: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case groupName
        case groupAvatarUrl
        case groupDescription
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "group_name": .groupName
                case "group_avatar_url": .groupAvatarUrl
                case "group_description": .groupDescription
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .groupName: "group_name"
            case .groupAvatarUrl: "group_avatar_url"
            case .groupDescription: "group_description"
            case .other(let value): value
            }
        }
    }
}
