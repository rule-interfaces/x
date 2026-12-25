public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesAdd: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var tag: String?

        public init(value: String, tag: String? = nil) {
            self.value = value
            self.tag = tag
        }
    }
}
