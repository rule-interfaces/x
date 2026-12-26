public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSubscription: Hashable, Sendable, JSON.Coded {
        public var subscribesToYou: Bool

        public init(subscribesToYou: Bool) {
            self.subscribesToYou = subscribesToYou
        }
    }
}
