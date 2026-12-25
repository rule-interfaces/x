public import Form

extension X.Path {
    public struct Calls: Sendable {
        let contract: X.API
        public var calendar: X.Path.Calls.Calendar { .init(contract: contract) }
        public var scheduled: X.Path.Calls.Scheduled { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Calls.Item { .init(contract: contract, id: id) }
        public func create(
            audioOnly: Bool? = nil,
            conversationId: String? = nil,
            joinPolicy: X.API.Calls.Request.Create.JoinPolicy? = nil,
            title: String? = nil
        ) async throws(X.Failure) -> X.CreateCallResponse {
            try await self.contract.calls.create(X.API.Calls.Request.Create(audioOnly: audioOnly, conversationId: conversationId, joinPolicy: joinPolicy, title: title))
        }

        public struct Calendar: Sendable {
            let contract: X.API
            public var link: X.Path.Calls.Calendar.Link { .init(contract: contract) }
            public var links: X.Path.Calls.Calendar.Links { .init(contract: contract) }

            public struct Link: Sendable {
                let contract: X.API
                public func create(provider: X.API.Calls.Calendar.Link.Request.Create.Provider) async throws(X.Failure) -> X.LinkCallCalendarResponse {
                    try await self.contract.calls.calendar.link.create(X.API.Calls.Calendar.Link.Request.Create(provider: provider))
                }
                public func delete(provider: X.API.Calls.Calendar.Link.Request.DeleteQuery.Provider, linkId: String? = nil) async throws(X.Failure) -> X.UnlinkCallCalendarResponse {
                    try await self.contract.calls.calendar.link.delete(X.API.Calls.Calendar.Link.Request.DeleteQuery(provider: provider, linkId: linkId))
                }
            }

            public struct Links: Sendable {
                let contract: X.API
                public func get() async throws(X.Failure) -> X.ListCallCalendarsResponse { try await self.contract.calls.calendar.links.get() }
            }
        }

        public struct Scheduled: Sendable {
            let contract: X.API
            public func callAsFunction(_ id: String) -> X.Path.Calls.Scheduled.Item { .init(contract: contract, id: id) }
            public func get(
                startTime: String? = nil,
                endTime: String? = nil,
                maxResults: Int64? = nil,
                scheduledCallFields: X.Joined<X.API.Calls.Scheduled.Request.GetQueryQuery.ScheduledCallFields>? = nil,
                expansions: X.Joined<X.API.Calls.Scheduled.Request.GetQueryQuery.Expansions>? = nil,
                callFields: X.Joined<X.API.Calls.Scheduled.Request.GetQueryQuery.CallFields>? = nil,
                userFields: X.Joined<X.API.Calls.Scheduled.Request.GetQueryQuery.UserFields>? = nil
            ) async throws(X.Failure) -> X.ListScheduledCallsResponse {
                try await self.contract.calls.scheduled.get(
                    X.API.Calls.Scheduled.Request.GetQueryQuery(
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
                    X.API.Calls.Scheduled.Request.Create(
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

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    scheduledCallFields: X.Joined<X.API.Calls.Scheduled.Request.GetIdQuery.ScheduledCallFields>? = nil,
                    expansions: X.Joined<X.API.Calls.Scheduled.Request.GetIdQuery.Expansions>? = nil,
                    callFields: X.Joined<X.API.Calls.Scheduled.Request.GetIdQuery.CallFields>? = nil,
                    userFields: X.Joined<X.API.Calls.Scheduled.Request.GetIdQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetScheduledCallResponse {
                    try await self.contract.calls.scheduled.get(
                        id: self.id,
                        X.API.Calls.Scheduled.Request.GetIdQuery(scheduledCallFields: scheduledCallFields, expansions: expansions, callFields: callFields, userFields: userFields)
                    )
                }
                public func replace(
                    description: String? = nil,
                    durationMinutes: Int64? = nil,
                    inviteeIds: [String]? = nil,
                    notifyInvitees: Bool? = nil,
                    occurrenceStartTime: String? = nil,
                    recurrence: String? = nil,
                    scope: X.API.Calls.Scheduled.Request.Replace.Scope? = nil,
                    startTime: String? = nil,
                    timeZone: String? = nil,
                    title: String? = nil
                ) async throws(X.Failure) -> X.UpdateScheduledCallResponse {
                    try await self.contract.calls.scheduled.replace(
                        id: self.id,
                        X.API.Calls.Scheduled.Request.Replace(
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
                public func delete(
                    scope: X.API.Calls.Scheduled.Request.DeleteQuery.Scope? = nil,
                    occurrenceStartTime: String? = nil,
                    notifyInvitees: Bool? = nil
                ) async throws(X.Failure) -> X.CancelScheduledCallResponse {
                    try await self.contract.calls.scheduled.delete(
                        id: self.id,
                        X.API.Calls.Scheduled.Request.DeleteQuery(scope: scope, occurrenceStartTime: occurrenceStartTime, notifyInvitees: notifyInvitees)
                    )
                }
                public func rsvp(
                    response: X.API.Calls.Scheduled.Request.Rsvp.Response,
                    occurrenceStartTime: String? = nil,
                    scope: X.API.Calls.Scheduled.Request.Rsvp.Scope? = nil
                ) async throws(X.Failure) -> X.RespondToScheduledCallResponse {
                    try await self.contract.calls.scheduled.rsvp(id: self.id, X.API.Calls.Scheduled.Request.Rsvp(response: response, occurrenceStartTime: occurrenceStartTime, scope: scope))
                }
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public func get(
                callFields: X.Joined<X.API.Calls.Request.GetQuery.CallFields>? = nil,
                expansions: X.Joined<String>? = nil,
                userFields: X.Joined<X.API.Calls.Request.GetQuery.UserFields>? = nil
            ) async throws(X.Failure) -> X.GetCallResponse {
                try await self.contract.calls.get(id: self.id, X.API.Calls.Request.GetQuery(callFields: callFields, expansions: expansions, userFields: userFields))
            }
            public func join(guest: X.JoinCallGuest? = nil, media: X.JoinCallMedia? = nil) async throws(X.Failure) -> X.JoinCallResponse {
                try await self.contract.calls.join(id: self.id, X.API.Calls.Request.Join(guest: guest, media: media))
            }
            public func leave(sessionId: String? = nil) async throws(X.Failure) -> X.LeaveCallResponse {
                try await self.contract.calls.leave(id: self.id, X.API.Calls.Request.Leave(sessionId: sessionId))
            }
        }
    }
}
