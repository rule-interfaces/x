public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analytics: Hashable, Sendable, JSON.Coded {
        public var appInstallAttempts: Int64?
        public var appOpens: Int64?
        public var bookmarks: Int64?
        public var detailExpands: Int64?
        public var emailTweet: Int64?
        public var engagements: Int64?
        public var follows: Int64?
        public var hashtagClicks: Int64?
        public var id: String?
        public var impressions: Int64?
        public var likes: Int64?
        public var mediaViews: Int64?
        public var permalinkClicks: Int64?
        public var quoteTweets: Int64?
        public var replies: Int64?
        public var retweets: Int64?
        public var shares: Int64?
        public var timestamp: String?
        public var timestampedMetrics: [X.Analytics.TimestampedMetrics]?
        public var unfollows: Int64?
        public var unlikes: Int64?
        public var urlClicks: Int64?
        public var userProfileClicks: Int64?

        public init(
            appInstallAttempts: Int64? = nil,
            appOpens: Int64? = nil,
            bookmarks: Int64? = nil,
            detailExpands: Int64? = nil,
            emailTweet: Int64? = nil,
            engagements: Int64? = nil,
            follows: Int64? = nil,
            hashtagClicks: Int64? = nil,
            id: String? = nil,
            impressions: Int64? = nil,
            likes: Int64? = nil,
            mediaViews: Int64? = nil,
            permalinkClicks: Int64? = nil,
            quoteTweets: Int64? = nil,
            replies: Int64? = nil,
            retweets: Int64? = nil,
            shares: Int64? = nil,
            timestamp: String? = nil,
            timestampedMetrics: [X.Analytics.TimestampedMetrics]? = nil,
            unfollows: Int64? = nil,
            unlikes: Int64? = nil,
            urlClicks: Int64? = nil,
            userProfileClicks: Int64? = nil
        ) {
            self.appInstallAttempts = appInstallAttempts
            self.appOpens = appOpens
            self.bookmarks = bookmarks
            self.detailExpands = detailExpands
            self.emailTweet = emailTweet
            self.engagements = engagements
            self.follows = follows
            self.hashtagClicks = hashtagClicks
            self.id = id
            self.impressions = impressions
            self.likes = likes
            self.mediaViews = mediaViews
            self.permalinkClicks = permalinkClicks
            self.quoteTweets = quoteTweets
            self.replies = replies
            self.retweets = retweets
            self.shares = shares
            self.timestamp = timestamp
            self.timestampedMetrics = timestampedMetrics
            self.unfollows = unfollows
            self.unlikes = unlikes
            self.urlClicks = urlClicks
            self.userProfileClicks = userProfileClicks
        }
    }
}

extension X.Analytics.TimestampedMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var appInstallAttempts: Int64?
        public var appOpens: Int64?
        public var bookmarks: Int64?
        public var detailExpands: Int64?
        public var emailTweet: Int64?
        public var engagements: Int64?
        public var follows: Int64?
        public var hashtagClicks: Int64?
        public var impressions: Int64?
        public var likes: Int64?
        public var mediaViews: Int64?
        public var permalinkClicks: Int64?
        public var quoteTweets: Int64?
        public var replies: Int64?
        public var retweets: Int64?
        public var shares: Int64?
        public var unfollows: Int64?
        public var unlikes: Int64?
        public var urlClicks: Int64?
        public var userProfileClicks: Int64?

        public init(
            appInstallAttempts: Int64? = nil,
            appOpens: Int64? = nil,
            bookmarks: Int64? = nil,
            detailExpands: Int64? = nil,
            emailTweet: Int64? = nil,
            engagements: Int64? = nil,
            follows: Int64? = nil,
            hashtagClicks: Int64? = nil,
            impressions: Int64? = nil,
            likes: Int64? = nil,
            mediaViews: Int64? = nil,
            permalinkClicks: Int64? = nil,
            quoteTweets: Int64? = nil,
            replies: Int64? = nil,
            retweets: Int64? = nil,
            shares: Int64? = nil,
            unfollows: Int64? = nil,
            unlikes: Int64? = nil,
            urlClicks: Int64? = nil,
            userProfileClicks: Int64? = nil
        ) {
            self.appInstallAttempts = appInstallAttempts
            self.appOpens = appOpens
            self.bookmarks = bookmarks
            self.detailExpands = detailExpands
            self.emailTweet = emailTweet
            self.engagements = engagements
            self.follows = follows
            self.hashtagClicks = hashtagClicks
            self.impressions = impressions
            self.likes = likes
            self.mediaViews = mediaViews
            self.permalinkClicks = permalinkClicks
            self.quoteTweets = quoteTweets
            self.replies = replies
            self.retweets = retweets
            self.shares = shares
            self.unfollows = unfollows
            self.unlikes = unlikes
            self.urlClicks = urlClicks
            self.userProfileClicks = userProfileClicks
        }
    }
}

extension X.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimestampedMetrics: Hashable, Sendable, JSON.Coded {
        public var metrics: X.Analytics.TimestampedMetrics.Metrics?
        public var timestamp: String?

        public init(metrics: X.Analytics.TimestampedMetrics.Metrics? = nil, timestamp: String? = nil) {
            self.metrics = metrics
            self.timestamp = timestamp
        }
    }
}
