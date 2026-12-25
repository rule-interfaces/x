public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditsDepletedProblem: Hashable, Sendable, JSON.Coded {
        public var billingUrl: String
        public var detail: String
        public var title: String
        public var type: String
        public var status: Int64?

        public init(billingUrl: String, detail: String, title: String, type: String, status: Int64? = nil) {
            self.billingUrl = billingUrl
            self.detail = detail
            self.title = title
            self.type = type
            self.status = status
        }
    }
}
