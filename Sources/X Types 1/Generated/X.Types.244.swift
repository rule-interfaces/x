public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var headline: String?
        public var hook: String?
        public var summary: String?

        public init(category: String? = nil, headline: String? = nil, hook: String? = nil, summary: String? = nil) {
            self.category = category
            self.headline = headline
            self.hook = hook
            self.summary = summary
        }
    }
}
