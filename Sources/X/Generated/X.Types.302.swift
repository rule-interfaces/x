public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Note: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var info: X.NoteInfo?
        public var scoringStatus: X.NoteScoringStatus?
        public var status: String?
        public var testResult: X.NoteTestResult?

        public init(id: String? = nil, info: X.NoteInfo? = nil, scoringStatus: X.NoteScoringStatus? = nil, status: String? = nil, testResult: X.NoteTestResult? = nil) {
            self.id = id
            self.info = info
            self.scoringStatus = scoringStatus
            self.status = status
            self.testResult = testResult
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCommunityNotesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
