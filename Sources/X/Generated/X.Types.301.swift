import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateCommunityNotesResponseData: Hashable, Sendable, JSON.Coded {
        public var claimOpinionScore: Double?

        public init(claimOpinionScore: Double? = nil) {
            self.claimOpinionScore = claimOpinionScore
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommunityNotesQuotaResponseData: Hashable, Sendable, JSON.Coded {
        public var canWriteNotes: Bool
        public var dailyWritingLimit: Int64
        @Named("notes_written_in_past_24_hours")
        public var notesWrittenInPast24Hours: Int64
        public var remainingQuota: Int64

        public init(canWriteNotes: Bool, dailyWritingLimit: Int64, notesWrittenInPast24Hours: Int64, remainingQuota: Int64) {
            self.canWriteNotes = canWriteNotes
            self.dailyWritingLimit = dailyWritingLimit
            self.notesWrittenInPast24Hours = notesWrittenInPast24Hours
            self.remainingQuota = remainingQuota
        }
    }
}
