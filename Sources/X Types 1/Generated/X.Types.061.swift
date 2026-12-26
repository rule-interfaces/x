public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkCallCalendarResponseData: Hashable, Sendable, JSON.Coded {
        public var unlinked: Bool

        public init(unlinked: Bool) {
            self.unlinked = unlinked
        }
    }
}
