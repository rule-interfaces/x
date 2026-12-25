public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnpinListResponseData: Hashable, Sendable, JSON.Coded {
        public var pinned: Bool

        public init(pinned: Bool) {
            self.pinned = pinned
        }
    }
}
