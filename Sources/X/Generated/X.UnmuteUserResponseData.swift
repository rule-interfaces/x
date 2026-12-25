public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muting: Bool

        public init(muting: Bool) {
            self.muting = muting
        }
    }
}
