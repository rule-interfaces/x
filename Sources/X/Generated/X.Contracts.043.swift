public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Calls.Scheduled {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Calls.Scheduled {
    public func callAsFunction(_ id: String) -> X.Path.Calls.Scheduled.Item { .init(contract: contract, id: id) }
}

extension X.Path.Calls.Scheduled.Item {
    public func get(
        scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields>? = nil,
        expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.Expansions>? = nil,
        callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.CallFields>? = nil,
        userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetScheduledCallResponse {
        try await self.contract.calls.scheduled.get(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.GetIdQuery(scheduledCallFields: scheduledCallFields, expansions: expansions, callFields: callFields, userFields: userFields)
        ).body
    }

    public func replace(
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
    ) async throws(X.Failure) -> X.UpdateScheduledCallResponse {
        try await self.contract.calls.scheduled.replace(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.Replace(
                description: description,
                durationMinutes: durationMinutes,
                inviteeIds: inviteeIds,
                notifyInvitees: notifyInvitees,
                occurrenceStartTime: occurrenceStartTime,
                recurrence: recurrence,
                scope: scope,
                startTime: startTime,
                timeZone: timeZone,
                title: title
            )
        ).body
    }

    public func delete(
        scope: XContracts1.Calls.Scheduled.Request.DeleteQuery.Scope? = nil,
        occurrenceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notifyInvitees: Bool? = nil
    ) async throws(X.Failure) -> X.CancelScheduledCallResponse {
        try await self.contract.calls.scheduled.delete(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.DeleteQuery(scope: scope, occurrenceStartTime: occurrenceStartTime, notifyInvitees: notifyInvitees)
        ).body
    }

    public func rsvp(
        response: XContracts1.Calls.Scheduled.Request.Rsvp.Response,
        occurrenceStartTime: String? = nil,
        scope: XContracts1.Calls.Scheduled.Request.Rsvp.Scope? = nil
    ) async throws(X.Failure) -> X.RespondToScheduledCallResponse {
        try await self.contract.calls.scheduled.rsvp(id: self.id, XContracts1.Calls.Scheduled.Request.Rsvp(response: response, occurrenceStartTime: occurrenceStartTime, scope: scope)).body
    }

    public func getReply(
        scheduledCallFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields>? = nil,
        expansions: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.Expansions>? = nil,
        callFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.CallFields>? = nil,
        userFields: X.Joined<XContracts1.Calls.Scheduled.Request.GetIdQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.GetIdHeaders, X.GetScheduledCallResponse> {
        try await self.contract.calls.scheduled.get(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.GetIdQuery(scheduledCallFields: scheduledCallFields, expansions: expansions, callFields: callFields, userFields: userFields)
        )
    }

    public func replaceReply(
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
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.ReplaceHeaders, X.UpdateScheduledCallResponse> {
        try await self.contract.calls.scheduled.replace(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.Replace(
                description: description,
                durationMinutes: durationMinutes,
                inviteeIds: inviteeIds,
                notifyInvitees: notifyInvitees,
                occurrenceStartTime: occurrenceStartTime,
                recurrence: recurrence,
                scope: scope,
                startTime: startTime,
                timeZone: timeZone,
                title: title
            )
        )
    }

    public func deleteReply(
        scope: XContracts1.Calls.Scheduled.Request.DeleteQuery.Scope? = nil,
        occurrenceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notifyInvitees: Bool? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.DeleteHeaders, X.CancelScheduledCallResponse> {
        try await self.contract.calls.scheduled.delete(
            id: self.id,
            XContracts1.Calls.Scheduled.Request.DeleteQuery(scope: scope, occurrenceStartTime: occurrenceStartTime, notifyInvitees: notifyInvitees)
        )
    }

    public func rsvpReply(
        response: XContracts1.Calls.Scheduled.Request.Rsvp.Response,
        occurrenceStartTime: String? = nil,
        scope: XContracts1.Calls.Scheduled.Request.Rsvp.Scope? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Calls.Scheduled.Reply.RsvpHeaders, X.RespondToScheduledCallResponse> {
        try await self.contract.calls.scheduled.rsvp(id: self.id, XContracts1.Calls.Scheduled.Request.Rsvp(response: response, occurrenceStartTime: occurrenceStartTime, scope: scope))
    }
}
