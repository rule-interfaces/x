import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Tweets {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Tweets.Analytics.Request.GetQuery) async throws(X.Failure) -> X.GetPostsAnalyticsResponse
        }
    }
}

extension X.API.Tweets.Analytics: HTTP.Interface {}

extension X.API.Tweets.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/analytics"
        HTTP.Query.form(X.API.Tweets.Analytics.Request.GetQuery.self)
    }
}

extension X.API.Tweets.Analytics {
    public enum Request {}
}

extension X.API.Tweets.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        public var startTime: String
        public var endTime: String
        public var granularity: X.API.Tweets.Analytics.Request.GetQuery.Granularity?
        @Named("analytics.fields")
        public var analyticsFields: X.Joined<X.API.Tweets.Analytics.Request.GetQuery.AnalyticsFields>?

        public init(
            ids: X.Joined<String>,
            startTime: String,
            endTime: String,
            granularity: X.API.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
            analyticsFields: X.Joined<X.API.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
        ) {
            self.ids = ids
            self.startTime = startTime
            self.endTime = endTime
            self.granularity = granularity
            self.analyticsFields = analyticsFields
        }
    }
}

extension X.API.Tweets.Analytics.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded {
        case hourly
        case weekly
        case daily
        case total
    }
}

extension X.API.Tweets.Analytics.Request.GetQuery {
    public enum AnalyticsFields: String, Hashable, Sendable, Form.Coded {
        case appInstallAttempts = "app_install_attempts"
        case appOpens = "app_opens"
        case bookmarks
        case detailExpands = "detail_expands"
        case emailTweet = "email_tweet"
        case engagements
        case follows
        case hashtagClicks = "hashtag_clicks"
        case id
        case impressions
        case likes
        case mediaViews = "media_views"
        case permalinkClicks = "permalink_clicks"
        case quoteTweets = "quote_tweets"
        case replies
        case retweets
        case shares
        case timestamp
        case timestampedMetrics = "timestamped_metrics"
        case unfollows
        case unlikes
        case urlClicks = "url_clicks"
        case userProfileClicks = "user_profile_clicks"
    }
}
