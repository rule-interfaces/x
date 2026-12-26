public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCallCalendarsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ListCallCalendarsResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.ListCallCalendarsResponse.Meta?

        public init(data: [X.ListCallCalendarsResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.ListCallCalendarsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.ListCallCalendarsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int32?

        public init(resultCount: Int32? = nil) {
            self.resultCount = resultCount
        }
    }
}
