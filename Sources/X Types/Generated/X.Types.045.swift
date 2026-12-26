public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkCallCalendarResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.LinkCallCalendarResponseData?
        public var errors: [X.Problem]?

        public init(data: X.LinkCallCalendarResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkCallCalendarResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.UnlinkCallCalendarResponseData?
        public var errors: [X.Problem]?

        public init(data: X.UnlinkCallCalendarResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
