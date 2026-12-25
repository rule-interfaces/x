public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HidePostsReplyResponseData: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?

        public init(hidden: Bool? = nil) {
            self.hidden = hidden
        }
    }
}
