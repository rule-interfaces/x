public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleCallResponseDataInvitees: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var response: String?

        public init(id: String? = nil, response: String? = nil) {
            self.id = id
            self.response = response
        }
    }
}
