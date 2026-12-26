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

extension XContracts1.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scheduled: Scheduled.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Calls.Scheduled.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.GetQueryHeaders, X.ListScheduledCallsResponse>
            func create(_ request: XContracts1.Calls.Scheduled.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.CreateHeaders, X.ScheduleCallResponse>
            func get(
                id: String,
                _ query: XContracts1.Calls.Scheduled.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.GetIdHeaders, X.GetScheduledCallResponse>
            func replace(
                id: String,
                _ request: XContracts1.Calls.Scheduled.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.ReplaceHeaders, X.UpdateScheduledCallResponse>
            func delete(
                id: String,
                _ query: XContracts1.Calls.Scheduled.Request.DeleteQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.DeleteHeaders, X.CancelScheduledCallResponse>
            func rsvp(
                id: String,
                _ request: XContracts1.Calls.Scheduled.Request.Rsvp
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.RsvpHeaders, X.RespondToScheduledCallResponse>
        }
    }
}

extension XContracts1.Calls.Scheduled: HTTP.Interface {}

extension XContracts1.Calls.Scheduled.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/calls/scheduled"
        HTTP.Query.form(XContracts1.Calls.Scheduled.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.ListScheduledCallsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.ListScheduledCallsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls/scheduled"
        HTTP.Body.json(XContracts1.Calls.Scheduled.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.CreateHeaders>, HTTP.Reply.JSON<X.ScheduleCallResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.ScheduleCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/calls/scheduled"
        \.id
        HTTP.Query.form(XContracts1.Calls.Scheduled.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetScheduledCallResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetScheduledCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/calls/scheduled"
        \.id
        HTTP.Body.json(XContracts1.Calls.Scheduled.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateScheduledCallResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateScheduledCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/calls/scheduled"
        \.id
        HTTP.Query.form(XContracts1.Calls.Scheduled.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.CancelScheduledCallResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.CancelScheduledCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled.Rsvp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls/scheduled"
        \.id
        "rsvp"
        HTTP.Body.json(XContracts1.Calls.Scheduled.Request.Rsvp.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Calls.Scheduled.Reply.RsvpHeaders>, HTTP.Reply.JSON<X.RespondToScheduledCallResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Calls.Scheduled.Reply.RsvpHeaders.self), HTTP.Reply.JSON(X.RespondToScheduledCallResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Calls.Scheduled {
    public enum Request {}
}

extension XContracts1.Calls.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxResults: Int32?
        @Named("scheduled_call.fields")
        public var scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.ScheduledCallFields>?
        public var expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.Expansions>?
        @Named("call.fields")
        public var callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.CallFields>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.UserFields>?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxResults: Int32? = nil,
            scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.ScheduledCallFields>? = nil,
            expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.Expansions>? = nil,
            callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.CallFields>? = nil,
            userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.UserFields>? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.maxResults = maxResults
            self.scheduledCallFields = scheduledCallFields
            self.expansions = expansions
            self.callFields = callFields
            self.userFields = userFields
        }
    }
}

extension XContracts1.Calls.Scheduled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var startTime: String
        public var description: String?
        public var durationMinutes: Int64?
        public var inviteeIds: [String]?
        public var notifyInvitees: Bool?
        public var recurrence: String?
        public var timeZone: String?
        public var title: String?

        public init(
            startTime: String,
            description: String? = nil,
            durationMinutes: Int64? = nil,
            inviteeIds: [String]? = nil,
            notifyInvitees: Bool? = nil,
            recurrence: String? = nil,
            timeZone: String? = nil,
            title: String? = nil
        ) {
            self.startTime = startTime
            self.description = description
            self.durationMinutes = durationMinutes
            self.inviteeIds = inviteeIds
            self.notifyInvitees = notifyInvitees
            self.recurrence = recurrence
            self.timeZone = timeZone
            self.title = title
        }
    }
}

extension XContracts1.Calls.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("scheduled_call.fields")
        public var scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields>?
        public var expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.Expansions>?
        @Named("call.fields")
        public var callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.CallFields>?
        @Named("user.fields")
        public var userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.UserFields>?

        public init(
            scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields>? = nil,
            expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.Expansions>? = nil,
            callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.CallFields>? = nil,
            userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.UserFields>? = nil
        ) {
            self.scheduledCallFields = scheduledCallFields
            self.expansions = expansions
            self.callFields = callFields
            self.userFields = userFields
        }
    }
}

extension XContracts1.Calls.Scheduled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var durationMinutes: Int64?
        public var inviteeIds: [String]?
        public var notifyInvitees: Bool?
        public var occurrenceStartTime: String?
        public var recurrence: String?
        public var scope: XContracts1.Calls.Scheduled.Request.Replace.Scope?
        public var startTime: String?
        public var timeZone: String?
        public var title: String?

        public init(
            description: String? = nil,
            durationMinutes: Int64? = nil,
            inviteeIds: [String]? = nil,
            notifyInvitees: Bool? = nil,
            occurrenceStartTime: String? = nil,
            recurrence: String? = nil,
            scope: XContracts1.Calls.Scheduled.Request.Replace.Scope? = nil,
            startTime: String? = nil,
            timeZone: String? = nil,
            title: String? = nil
        ) {
            self.description = description
            self.durationMinutes = durationMinutes
            self.inviteeIds = inviteeIds
            self.notifyInvitees = notifyInvitees
            self.occurrenceStartTime = occurrenceStartTime
            self.recurrence = recurrence
            self.scope = scope
            self.startTime = startTime
            self.timeZone = timeZone
            self.title = title
        }
    }
}

extension XContracts1.Calls.Scheduled.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var scope: XContracts1.Calls.Scheduled.Request.DeleteQuery.Scope?
        public var occurrenceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notifyInvitees: Bool?

        public init(scope: XContracts1.Calls.Scheduled.Request.DeleteQuery.Scope? = nil, occurrenceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, notifyInvitees: Bool? = nil) {
            self.scope = scope
            self.occurrenceStartTime = occurrenceStartTime
            self.notifyInvitees = notifyInvitees
        }
    }
}

extension XContracts1.Calls.Scheduled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rsvp: Hashable, Sendable, JSON.Coded {
        public var response: XContracts1.Calls.Scheduled.Request.Rsvp.Response
        public var occurrenceStartTime: String?
        public var scope: XContracts1.Calls.Scheduled.Request.Rsvp.Scope?

        public init(response: XContracts1.Calls.Scheduled.Request.Rsvp.Response, occurrenceStartTime: String? = nil, scope: XContracts1.Calls.Scheduled.Request.Rsvp.Scope? = nil) {
            self.response = response
            self.occurrenceStartTime = occurrenceStartTime
            self.scope = scope
        }
    }
}

extension XContracts1.Calls.Scheduled {
    public enum Reply {}
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Reply {
    public struct RsvpHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery.ScheduledCallFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery.CallFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery {
    public enum ScheduledCallFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case calendar
        case callId = "call_id"
        case description
        case endTime = "end_time"
        case id
        case joinUrl = "join_url"
        case occurrenceStartTime = "occurrence_start_time"
        case recurrence
        case startTime = "start_time"
        case status
        case timeZone = "time_zone"
        case title
    }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case callId = "call_id"
        case invitees
        case organizerId = "organizer_id"
    }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery {
    public enum CallFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case createdAt = "created_at"
        case id
        case joinPolicy = "join_policy"
        case joinUrl = "join_url"
        case participantCount = "participant_count"
        case title
        case viewerMayJoin = "viewer_may_join"
    }
}

extension XContracts1.Calls.Scheduled.Request.GetQuery {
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

extension XContracts1.Calls.Scheduled.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.GetQueryHeaders {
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

extension XContracts1.Calls.Scheduled.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.CreateHeaders {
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

extension XContracts1.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery.Expansions {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery.CallFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery.UserFields {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery {
    public enum ScheduledCallFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case calendar
        case callId = "call_id"
        case description
        case endTime = "end_time"
        case id
        case joinUrl = "join_url"
        case occurrenceStartTime = "occurrence_start_time"
        case recurrence
        case startTime = "start_time"
        case status
        case timeZone = "time_zone"
        case title
    }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery {
    public enum Expansions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case callId = "call_id"
        case invitees
        case organizerId = "organizer_id"
    }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery {
    public enum CallFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case createdAt = "created_at"
        case id
        case joinPolicy = "join_policy"
        case joinUrl = "join_url"
        case participantCount = "participant_count"
        case title
        case viewerMayJoin = "viewer_may_join"
    }
}

extension XContracts1.Calls.Scheduled.Request.GetIdQuery {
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

extension XContracts1.Calls.Scheduled.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.GetIdHeaders {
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

extension XContracts1.Calls.Scheduled.Request.Replace.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "this": .this
            case "this_and_following": .thisAndFollowing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .this: "this"
        case .thisAndFollowing: "this_and_following"
        case .other(let value): value
        }
    }
}

extension XContracts1.Calls.Scheduled.Request.Replace {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case this
        case thisAndFollowing
        case other(String)
    }
}

extension XContracts1.Calls.Scheduled.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.ReplaceHeaders {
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

extension XContracts1.Calls.Scheduled.Request.DeleteQuery.Scope {
    public var description: String { rawValue }
}

extension XContracts1.Calls.Scheduled.Request.DeleteQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case this
        case thisAndFollowing = "this_and_following"
    }
}

extension XContracts1.Calls.Scheduled.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.DeleteHeaders {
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

extension XContracts1.Calls.Scheduled.Request.Rsvp.Response {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "declined": .declined
            case "tentative": .tentative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .declined: "declined"
        case .tentative: "tentative"
        case .other(let value): value
        }
    }
}

extension XContracts1.Calls.Scheduled.Request.Rsvp.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "this": .this
            case "this_and_following": .thisAndFollowing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .this: "this"
        case .thisAndFollowing: "this_and_following"
        case .other(let value): value
        }
    }
}

extension XContracts1.Calls.Scheduled.Request.Rsvp {
    public enum Response: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case declined
        case tentative
        case other(String)
    }
}

extension XContracts1.Calls.Scheduled.Request.Rsvp {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case this
        case thisAndFollowing
        case other(String)
    }
}

extension XContracts1.Calls.Scheduled.Reply.RsvpHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Calls.Scheduled.Reply.RsvpHeaders {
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
