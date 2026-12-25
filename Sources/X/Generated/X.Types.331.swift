public import JSON
public import JSON_Macros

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserBroadcastResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcast: X.GetUserBroadcastResponseDataBroadcast

        public init(broadcast: X.GetUserBroadcastResponseDataBroadcast) {
            self.broadcast = broadcast
        }
    }
}
