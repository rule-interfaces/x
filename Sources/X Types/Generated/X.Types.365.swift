public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcast: X.CreateUserBroadcastResponseDataBroadcast
        public var shareUrl: String
        public var videoAccess: JSON

        public init(broadcast: X.CreateUserBroadcastResponseDataBroadcast, shareUrl: String, videoAccess: JSON) {
            self.broadcast = broadcast
            self.shareUrl = shareUrl
            self.videoAccess = videoAccess
        }
    }
}
