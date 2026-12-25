public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastCohostResponseData: Hashable, Sendable, JSON.Coded {
        public var onAir: Bool

        public init(onAir: Bool) {
            self.onAir = onAir
        }
    }
}
