public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledCall: Hashable, Sendable, JSON.Coded {
        public var calendar: String?
        public var callId: String?
        public var description: String?
        public var endTime: String?
        public var id: String?
        public var invitees: [X.ScheduledCall.Invitees]?
        public var joinUrl: String?
        public var occurrenceStartTime: String?
        public var organizerId: String?
        public var recurrence: String?
        public var startTime: String?
        public var status: String?
        public var timeZone: String?
        public var title: String?

        public init(
            calendar: String? = nil,
            callId: String? = nil,
            description: String? = nil,
            endTime: String? = nil,
            id: String? = nil,
            invitees: [X.ScheduledCall.Invitees]? = nil,
            joinUrl: String? = nil,
            occurrenceStartTime: String? = nil,
            organizerId: String? = nil,
            recurrence: String? = nil,
            startTime: String? = nil,
            status: String? = nil,
            timeZone: String? = nil,
            title: String? = nil
        ) {
            self.calendar = calendar
            self.callId = callId
            self.description = description
            self.endTime = endTime
            self.id = id
            self.invitees = invitees
            self.joinUrl = joinUrl
            self.occurrenceStartTime = occurrenceStartTime
            self.organizerId = organizerId
            self.recurrence = recurrence
            self.startTime = startTime
            self.status = status
            self.timeZone = timeZone
            self.title = title
        }
    }
}

extension X.ScheduledCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invitees: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var response: String

        public init(id: String, response: String) {
            self.id = id
            self.response = response
        }
    }
}
