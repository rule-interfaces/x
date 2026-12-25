public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnrepostPostResponseData: Hashable, Sendable, JSON.Coded {
        public var retweeted: Bool

        public init(retweeted: Bool) {
            self.retweeted = retweeted
        }
    }
}
