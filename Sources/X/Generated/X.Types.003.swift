public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountActivitySubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteAccountActivitySubscriptionResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteAccountActivitySubscriptionResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityStreamResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ActivityStreamResponse.Data?
        public var errors: [X.Problem]?

        public init(data: X.ActivityStreamResponse.Data? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X.ActivityStreamResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventType: String?
        public var eventUuid: String?
        public var filter: X.ActivitySubscriptionFilter?
        public var includes: X.Expansions?
        public var payload: X.ActivityStreamingResponsePayload?
        public var tag: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventType: String? = nil,
            eventUuid: String? = nil,
            filter: X.ActivitySubscriptionFilter? = nil,
            includes: X.Expansions? = nil,
            payload: X.ActivityStreamingResponsePayload? = nil,
            tag: String? = nil
        ) {
            self.createdAt = createdAt
            self.eventType = eventType
            self.eventUuid = eventUuid
            self.filter = filter
            self.includes = includes
            self.payload = payload
            self.tag = tag
        }
    }
}
