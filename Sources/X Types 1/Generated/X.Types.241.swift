public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Poll: Hashable, Sendable, JSON.Coded {
        public var durationMinutes: Int64?
        public var endDatetime: String?
        public var id: String?
        public var options: [X.Poll.Options]?
        public var votingStatus: String?

        public init(durationMinutes: Int64? = nil, endDatetime: String? = nil, id: String? = nil, options: [X.Poll.Options]? = nil, votingStatus: String? = nil) {
            self.durationMinutes = durationMinutes
            self.endDatetime = endDatetime
            self.id = id
            self.options = options
            self.votingStatus = votingStatus
        }
    }
}

extension X.Poll {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var position: Int64
        public var votes: Int64

        public init(label: String, position: Int64, votes: Int64) {
            self.label = label
            self.position = position
            self.votes = votes
        }
    }
}
