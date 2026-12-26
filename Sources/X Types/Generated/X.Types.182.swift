public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCommunityNotesWrittenResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Note]?
        public var errors: [X.Problem]?
        public var meta: X.SearchCommunityNotesWrittenResponse.Meta?

        public init(data: [X.Note]? = nil, errors: [X.Problem]? = nil, meta: X.SearchCommunityNotesWrittenResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.SearchCommunityNotesWrittenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int32?

        public init(nextToken: String? = nil, resultCount: Int32? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
