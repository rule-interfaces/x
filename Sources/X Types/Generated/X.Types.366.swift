public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcast: X.GetUserBroadcastResponseDataBroadcast

        public init(broadcast: X.GetUserBroadcastResponseDataBroadcast) {
            self.broadcast = broadcast
        }
    }
}
