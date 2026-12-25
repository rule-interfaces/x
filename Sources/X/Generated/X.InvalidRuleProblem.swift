public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidRuleProblem: Hashable, Sendable, JSON.Coded {
        public var details: [String]
        public var title: String
        public var type: String
        public var detail: String?
        public var value: String?

        public init(details: [String], title: String, type: String, detail: String? = nil, value: String? = nil) {
            self.details = details
            self.title = title
            self.type = type
            self.detail = detail
            self.value = value
        }
    }
}
