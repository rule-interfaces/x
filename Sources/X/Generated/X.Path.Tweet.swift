extension X.Path {
    public struct Tweet: Sendable {
        let contract: X.API
        let tweetId: String
        public var hidden: X.Path.Tweet.Hidden { .init(contract: contract, tweetId: tweetId) }

        public struct Hidden: Sendable {
            let contract: X.API
            let tweetId: String
            public func replace(hidden: Bool) async throws(X.Failure) -> X.HidePostsReplyResponse {
                try await self.contract.tweets.hidden.replace(tweetId: self.tweetId, X.API.Tweets.Hidden.Request.Replace(hidden: hidden))
            }
        }
    }
}
