public import JSON
public import JSON_Macros
public import X_Types_1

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
