public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCappedProblem: Hashable, Sendable, JSON.Coded {
        public var cap: Int64
        public var detail: String
        public var title: String
        public var type: String
        public var used: Int64
        public var status: Int64?

        public init(cap: Int64, detail: String, title: String, type: String, used: Int64, status: Int64? = nil) {
            self.cap = cap
            self.detail = detail
            self.title = title
            self.type = type
            self.used = used
            self.status = status
        }
    }
}
