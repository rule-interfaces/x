extension X {
    public struct Path: Sendable {
        let contract: X.API
        public var account: X.Path.Account { .init(contract: contract) }
        public var accountActivity: X.Path.AccountActivity { .init(contract: contract) }
        public var activity: X.Path.Activity { .init(contract: contract) }
        public var articles: X.Path.Articles { .init(contract: contract) }
        public var bots: X.Path.Bots { .init(contract: contract) }
        public var broadcasts: X.Path.Broadcasts { .init(contract: contract) }
        public var calls: X.Path.Calls { .init(contract: contract) }
        public var chat: X.Path.Chat { .init(contract: contract) }
        public var communities: X.Path.Communities { .init(contract: contract) }
        public var compliance: X.Path.Compliance { .init(contract: contract) }
        public var connections: X.Path.Connections { .init(contract: contract) }
        public var dmConversations: X.Path.DmConversations { .init(contract: contract) }
        public var dmEvents: X.Path.DmEvents { .init(contract: contract) }
        public var likes: X.Path.Likes { .init(contract: contract) }
        public var lists: X.Path.Lists { .init(contract: contract) }
        public var media: X.Path.Media { .init(contract: contract) }
        public var news: X.Path.News { .init(contract: contract) }
        public var notes: X.Path.Notes { .init(contract: contract) }
        public var openapiJson: X.Path.OpenapiJson { .init(contract: contract) }
        public var posts: X.Path.Posts { .init(contract: contract) }
        public var region: X.Path.Region { .init(contract: contract) }
        public var sources: X.Path.Sources { .init(contract: contract) }
        public var spaces: X.Path.Spaces { .init(contract: contract) }
        public var trends: X.Path.Trends { .init(contract: contract) }
        public var tweets: X.Path.Tweets { .init(contract: contract) }
        public var usage: X.Path.Usage { .init(contract: contract) }
        public var users: X.Path.Users { .init(contract: contract) }
        public var webhooks: X.Path.Webhooks { .init(contract: contract) }
        public func article(_ articleId: String) -> X.Path.Article { .init(contract: contract, articleId: articleId) }
        public func endpoint(_ endpointId: String) -> X.Path.Endpoint { .init(contract: contract, endpointId: endpointId) }
        public func dmConversation(_ dmConversationId: String) -> X.Path.DmConversation { .init(contract: contract, dmConversationId: dmConversationId) }
        public func event(_ eventId: String) -> X.Path.Event { .init(contract: contract, eventId: eventId) }
        public func mediaKey(_ mediaKey: String) -> X.Path.MediaKey { .init(contract: contract, mediaKey: mediaKey) }
        public func tweet(_ tweetId: String) -> X.Path.Tweet { .init(contract: contract, tweetId: tweetId) }
        public func sourceUser(_ sourceUserId: String) -> X.Path.SourceUser { .init(contract: contract, sourceUserId: sourceUserId) }
        public func webhook(_ webhookId: String) -> X.Path.Webhook { .init(contract: contract, webhookId: webhookId) }

        public init(_ api: X.API) { contract = api }
    }
}
