public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSubscription: Hashable, Sendable, JSON.Coded {
        public var subscribesToYou: Bool

        public init(subscribesToYou: Bool) {
            self.subscribesToYou = subscribesToYou
        }
    }
}
