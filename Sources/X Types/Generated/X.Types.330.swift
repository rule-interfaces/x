public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatConversation: Hashable, Sendable, JSON.Coded {
        public var adminIds: [String]?
        public var adminSettings: X.ChatConversationAdminSettings?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var groupAvatarUrl: String?
        public var groupDescription: String?
        public var groupDescriptionKeyVersion: String?
        public var groupName: String?
        public var id: String?
        public var invite: X.ChatConversationInvite?
        public var isArchived: Bool?
        public var isMuted: Bool?
        public var lastReadEventId: String?
        public var memberIds: [String]?
        public var messageTtlMs: Int64?
        public var newestEventId: String?
        public var participantIds: [String]?
        public var pendingMemberIds: [String]?
        public var screenCaptureBlockingEnabled: Bool?
        public var screenCaptureDetectionEnabled: Bool?
        public var type: String?
        public var unread: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            adminIds: [String]? = nil,
            adminSettings: X.ChatConversationAdminSettings? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            groupAvatarUrl: String? = nil,
            groupDescription: String? = nil,
            groupDescriptionKeyVersion: String? = nil,
            groupName: String? = nil,
            id: String? = nil,
            invite: X.ChatConversationInvite? = nil,
            isArchived: Bool? = nil,
            isMuted: Bool? = nil,
            lastReadEventId: String? = nil,
            memberIds: [String]? = nil,
            messageTtlMs: Int64? = nil,
            newestEventId: String? = nil,
            participantIds: [String]? = nil,
            pendingMemberIds: [String]? = nil,
            screenCaptureBlockingEnabled: Bool? = nil,
            screenCaptureDetectionEnabled: Bool? = nil,
            type: String? = nil,
            unread: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.adminIds = adminIds
            self.adminSettings = adminSettings
            self.createdAt = createdAt
            self.groupAvatarUrl = groupAvatarUrl
            self.groupDescription = groupDescription
            self.groupDescriptionKeyVersion = groupDescriptionKeyVersion
            self.groupName = groupName
            self.id = id
            self.invite = invite
            self.isArchived = isArchived
            self.isMuted = isMuted
            self.lastReadEventId = lastReadEventId
            self.memberIds = memberIds
            self.messageTtlMs = messageTtlMs
            self.newestEventId = newestEventId
            self.participantIds = participantIds
            self.pendingMemberIds = pendingMemberIds
            self.screenCaptureBlockingEnabled = screenCaptureBlockingEnabled
            self.screenCaptureDetectionEnabled = screenCaptureDetectionEnabled
            self.type = type
            self.unread = unread
            self.updatedAt = updatedAt
        }
    }
}
