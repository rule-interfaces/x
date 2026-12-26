public import HTTP
public import HTTP_Router_Interface
public import Interface
public import X_Contracts_1
public import X_Contracts_2
public import X_Contracts_3
public import X_Contracts_4

extension XContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var account: XContracts1.Account { get }
            var accountActivity: XContracts1.AccountActivity { get }
            var activity: XContracts1.Activity { get }
            var articles: XContracts1.Articles { get }
            var bots: XContracts1.Bots { get }
            var broadcasts: XContracts1.Broadcasts { get }
            var calls: XContracts1.Calls { get }
            var chat: XContracts1.Chat { get }
            var communities: XContracts2.Communities { get }
            var compliance: XContracts2.Compliance { get }
            var connections: XContracts2.Connections { get }
            var dmConversations: XContracts2.DmConversations { get }
            var dmEvents: XContracts2.DmEvents { get }
            var likes: XContracts2.Likes { get }
            var lists: XContracts2.Lists { get }
            var media: XContracts2.Media { get }
            var news: XContracts2.News { get }
            var notes: XContracts2.Notes { get }
            var openapiJson: XContracts2.OpenapiJson { get }
            var posts: XContracts2.Posts { get }
            var region: XContracts2.Region { get }
            var sources: XContracts2.Sources { get }
            var spaces: XContracts2.Spaces { get }
            var trends: XContracts2.Trends { get }
            var tweets: XContracts3.Tweets { get }
            var usage: XContracts3.Usage { get }
            var users: XContracts3.Users { get }
            var webhooks: XContracts4.Webhooks { get }
        }
    }
}

extension XContracts.API: HTTP.Interface {}

extension XContracts.API {
    public typealias Account = XContracts1.Account
}

extension XContracts.API {
    public typealias AccountActivity = XContracts1.AccountActivity
}

extension XContracts.API {
    public typealias Activity = XContracts1.Activity
}

extension XContracts.API {
    public typealias Articles = XContracts1.Articles
}

extension XContracts.API {
    public typealias Bots = XContracts1.Bots
}

extension XContracts.API {
    public typealias Broadcasts = XContracts1.Broadcasts
}

extension XContracts.API {
    public typealias Calls = XContracts1.Calls
}

extension XContracts.API {
    public typealias Chat = XContracts1.Chat
}

extension XContracts.API {
    public typealias Communities = XContracts2.Communities
}

extension XContracts.API {
    public typealias Compliance = XContracts2.Compliance
}

extension XContracts.API {
    public typealias Connections = XContracts2.Connections
}

extension XContracts.API {
    public typealias DmConversations = XContracts2.DmConversations
}

extension XContracts.API {
    public typealias DmEvents = XContracts2.DmEvents
}

extension XContracts.API {
    public typealias Likes = XContracts2.Likes
}

extension XContracts.API {
    public typealias Lists = XContracts2.Lists
}

extension XContracts.API {
    public typealias Media = XContracts2.Media
}

extension XContracts.API {
    public typealias News = XContracts2.News
}

extension XContracts.API {
    public typealias Notes = XContracts2.Notes
}

extension XContracts.API {
    public typealias OpenapiJson = XContracts2.OpenapiJson
}

extension XContracts.API {
    public typealias Posts = XContracts2.Posts
}

extension XContracts.API {
    public typealias Region = XContracts2.Region
}

extension XContracts.API {
    public typealias Sources = XContracts2.Sources
}

extension XContracts.API {
    public typealias Spaces = XContracts2.Spaces
}

extension XContracts.API {
    public typealias Trends = XContracts2.Trends
}

extension XContracts.API {
    public typealias Tweets = XContracts3.Tweets
}

extension XContracts.API {
    public typealias Usage = XContracts3.Usage
}

extension XContracts.API {
    public typealias Users = XContracts3.Users
}

extension XContracts.API {
    public typealias Webhooks = XContracts4.Webhooks
}
