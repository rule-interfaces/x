public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var account: X.API.Account { get }
            var accountActivity: X.API.AccountActivity { get }
            var activity: X.API.Activity { get }
            var articles: X.API.Articles { get }
            var bots: X.API.Bots { get }
            var broadcasts: X.API.Broadcasts { get }
            var calls: X.API.Calls { get }
            var chat: X.API.Chat { get }
            var communities: X.API.Communities { get }
            var compliance: X.API.Compliance { get }
            var connections: X.API.Connections { get }
            var dmConversations: X.API.DmConversations { get }
            var dmEvents: X.API.DmEvents { get }
            var likes: X.API.Likes { get }
            var lists: X.API.Lists { get }
            var media: X.API.Media { get }
            var news: X.API.News { get }
            var notes: X.API.Notes { get }
            var openapiJson: X.API.OpenapiJson { get }
            var posts: X.API.Posts { get }
            var region: X.API.Region { get }
            var sources: X.API.Sources { get }
            var spaces: X.API.Spaces { get }
            var trends: X.API.Trends { get }
            var tweets: X.API.Tweets { get }
            var usage: X.API.Usage { get }
            var users: X.API.Users { get }
            var webhooks: X.API.Webhooks { get }
        }
    }
}

extension X.API: HTTP.Interface {}
