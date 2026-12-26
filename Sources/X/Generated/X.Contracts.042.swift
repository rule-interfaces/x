public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Calls {
    public struct Scheduled: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Calls {
    public var scheduled: X.Path.Calls.Scheduled { .init(contract: contract) }
}

extension X.Path.Calls.Scheduled {
    public func get(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxResults: Int32? = nil,
        scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.ScheduledCallFields>? = nil,
        expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.Expansions>? = nil,
        callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.CallFields>? = nil,
        userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.ListScheduledCallsResponse {
        try await self.contract.calls.scheduled.get(
            XContracts1.Calls.Scheduled.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                maxResults: maxResults,
                scheduledCallFields: scheduledCallFields,
                expansions: expansions,
                callFields: callFields,
                userFields: userFields
            )
        ).body
    }

    public func create(
        startTime: String,
        description: String? = nil,
        durationMinutes: Int64? = nil,
        inviteeIds: [String]? = nil,
        notifyInvitees: Bool? = nil,
        recurrence: String? = nil,
        timeZone: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.ScheduleCallResponse {
        try await self.contract.calls.scheduled.create(
            XContracts1.Calls.Scheduled.Request.Create(
                startTime: startTime,
                description: description,
                durationMinutes: durationMinutes,
                inviteeIds: inviteeIds,
                notifyInvitees: notifyInvitees,
                recurrence: recurrence,
                timeZone: timeZone,
                title: title
            )
        ).body
    }

    public func getReply(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxResults: Int32? = nil,
        scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.ScheduledCallFields>? = nil,
        expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.Expansions>? = nil,
        callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.CallFields>? = nil,
        userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.GetQueryHeaders, X.ListScheduledCallsResponse> {
        try await self.contract.calls.scheduled.get(
            XContracts1.Calls.Scheduled.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                maxResults: maxResults,
                scheduledCallFields: scheduledCallFields,
                expansions: expansions,
                callFields: callFields,
                userFields: userFields
            )
        )
    }

    public func createReply(
        startTime: String,
        description: String? = nil,
        durationMinutes: Int64? = nil,
        inviteeIds: [String]? = nil,
        notifyInvitees: Bool? = nil,
        recurrence: String? = nil,
        timeZone: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.CreateHeaders, X.ScheduleCallResponse> {
        try await self.contract.calls.scheduled.create(
            XContracts1.Calls.Scheduled.Request.Create(
                startTime: startTime,
                description: description,
                durationMinutes: durationMinutes,
                inviteeIds: inviteeIds,
                notifyInvitees: notifyInvitees,
                recurrence: recurrence,
                timeZone: timeZone,
                title: title
            )
        )
    }
}
