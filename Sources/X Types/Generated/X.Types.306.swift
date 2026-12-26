public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var activeFollowerCount: Int64?
        public var affiliation: X.UserAffiliation?
        public var confirmedEmail: String?
        public var connectionStatus: [X.User.ConnectionStatus]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var entities: X.UserEntities?
        public var id: String?
        public var isIdentityVerified: Bool?
        public var location: String?
        public var mostRecentPostId: String?
        public var name: String?
        public var orgOnly: Bool?
        public var parody: Bool?
        public var pinnedPostId: String?
        public var profileBannerUrl: String?
        public var profileImageUrl: String?
        public var protected: Bool?
        public var publicMetrics: X.UserPublicMetrics?
        public var receivesYourChat: String?
        public var receivesYourDm: Bool?
        public var subscriberCount: Int64?
        public var subscribesToYou: Bool?
        public var subscription: X.UserSubscription?
        public var subscriptionType: String?
        public var url: String?
        public var username: String?
        public var verified: Bool?
        public var verifiedFollowersCount: Int64?
        public var verifiedType: String?
        public var withheld: X.UserWithheld?

        public init(
            activeFollowerCount: Int64? = nil,
            affiliation: X.UserAffiliation? = nil,
            confirmedEmail: String? = nil,
            connectionStatus: [X.User.ConnectionStatus]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            entities: X.UserEntities? = nil,
            id: String? = nil,
            isIdentityVerified: Bool? = nil,
            location: String? = nil,
            mostRecentPostId: String? = nil,
            name: String? = nil,
            orgOnly: Bool? = nil,
            parody: Bool? = nil,
            pinnedPostId: String? = nil,
            profileBannerUrl: String? = nil,
            profileImageUrl: String? = nil,
            protected: Bool? = nil,
            publicMetrics: X.UserPublicMetrics? = nil,
            receivesYourChat: String? = nil,
            receivesYourDm: Bool? = nil,
            subscriberCount: Int64? = nil,
            subscribesToYou: Bool? = nil,
            subscription: X.UserSubscription? = nil,
            subscriptionType: String? = nil,
            url: String? = nil,
            username: String? = nil,
            verified: Bool? = nil,
            verifiedFollowersCount: Int64? = nil,
            verifiedType: String? = nil,
            withheld: X.UserWithheld? = nil
        ) {
            self.activeFollowerCount = activeFollowerCount
            self.affiliation = affiliation
            self.confirmedEmail = confirmedEmail
            self.connectionStatus = connectionStatus
            self.createdAt = createdAt
            self.description = description
            self.entities = entities
            self.id = id
            self.isIdentityVerified = isIdentityVerified
            self.location = location
            self.mostRecentPostId = mostRecentPostId
            self.name = name
            self.orgOnly = orgOnly
            self.parody = parody
            self.pinnedPostId = pinnedPostId
            self.profileBannerUrl = profileBannerUrl
            self.profileImageUrl = profileImageUrl
            self.protected = protected
            self.publicMetrics = publicMetrics
            self.receivesYourChat = receivesYourChat
            self.receivesYourDm = receivesYourDm
            self.subscriberCount = subscriberCount
            self.subscribesToYou = subscribesToYou
            self.subscription = subscription
            self.subscriptionType = subscriptionType
            self.url = url
            self.username = username
            self.verified = verified
            self.verifiedFollowersCount = verifiedFollowersCount
            self.verifiedType = verifiedType
            self.withheld = withheld
        }
    }
}

extension X.User.ConnectionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocking": .blocking
            case "follow_request_received": .followRequestReceived
            case "follow_request_sent": .followRequestSent
            case "followed_by": .followedBy
            case "following": .following
            case "muting": .muting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocking: "blocking"
        case .followRequestReceived: "follow_request_received"
        case .followRequestSent: "follow_request_sent"
        case .followedBy: "followed_by"
        case .following: "following"
        case .muting: "muting"
        case .other(let value): value
        }
    }
}

extension X.User {
    public enum ConnectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocking
        case followRequestReceived
        case followRequestSent
        case followedBy
        case following
        case muting
        case other(String)
    }
}
