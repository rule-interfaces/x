public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_3
public import X_Types
public import X_Types_1

extension X.Path.Tweet {
    public struct Hidden: Sendable {
        package let contract: XContracts.API
        package let tweetId: String
    }
}

extension X.Path.Tweet {
    public var hidden: X.Path.Tweet.Hidden { .init(contract: contract, tweetId: tweetId) }
}

extension X.Path.Tweet.Hidden {
    public func replace(hidden: Bool) async throws(X.Failure) -> X.HidePostsReplyResponse {
        try await self.contract.tweets.hidden.replace(tweetId: self.tweetId, XContracts3.Tweets.Hidden.Request.Replace(hidden: hidden)).body
    }

    public func replaceReply(hidden: Bool) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Hidden.Reply.ReplaceHeaders, X.HidePostsReplyResponse> {
        try await self.contract.tweets.hidden.replace(tweetId: self.tweetId, XContracts3.Tweets.Hidden.Request.Replace(hidden: hidden))
    }
}
