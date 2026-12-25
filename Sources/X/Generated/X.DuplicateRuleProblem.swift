public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateRuleProblem: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var type: String
        public var value: String
        public var detail: String?
        public var id: String?

        public init(title: String, type: String, value: String, detail: String? = nil, id: String? = nil) {
            self.title = title
            self.type = type
            self.value = value
            self.detail = detail
            self.id = id
        }
    }
}
