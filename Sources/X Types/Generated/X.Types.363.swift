public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserBroadcastStateResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcast: X.UpdateUserBroadcastStateResponseDataBroadcast?
        public var success: Bool?
        public var tweetError: String?

        public init(broadcast: X.UpdateUserBroadcastStateResponseDataBroadcast? = nil, success: Bool? = nil, tweetError: String? = nil) {
            self.broadcast = broadcast
            self.success = success
            self.tweetError = tweetError
        }
    }
}
