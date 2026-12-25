public import JSON
public import JSON_Macros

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserBroadcastsResponseData: Hashable, Sendable, JSON.Coded {
        public var broadcasts: [X.ListUserBroadcastsResponseDataBroadcasts]
        public var nextToken: X.ListUserBroadcastsResponseDataNextToken?

        public init(broadcasts: [X.ListUserBroadcastsResponseDataBroadcasts], nextToken: X.ListUserBroadcastsResponseDataNextToken? = nil) {
            self.broadcasts = broadcasts
            self.nextToken = nextToken
        }
    }
}
