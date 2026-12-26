public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileUpdateActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var after: String?
        public var before: String?

        public init(after: String? = nil, before: String? = nil) {
            self.after = after
            self.before = before
        }
    }
}
