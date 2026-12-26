public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import X_Types
public import X_Types_1

extension XContracts3.Tweets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts3.Tweets.Analytics.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts3.Tweets.Analytics.Reply.GetHeaders, X.GetPostsAnalyticsResponse>
        }
    }
}

extension XContracts3.Tweets.Analytics: HTTP.Interface {}

extension XContracts3.Tweets.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tweets/analytics"
        HTTP.Query.form(XContracts3.Tweets.Analytics.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts3.Tweets.Analytics.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetPostsAnalyticsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts3.Tweets.Analytics.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetPostsAnalyticsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts3.Tweets.Analytics {
    public enum Request {}
}

extension XContracts3.Tweets.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: X.Joined<String>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var granularity: XContracts3.Tweets.Analytics.Request.GetQuery.Granularity?
        @Named("analytics.fields")
        public var analyticsFields: X.Joined<XContracts3.Tweets.Analytics.Request.GetQuery.AnalyticsFields>?

        public init(
            ids: X.Joined<String>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            granularity: XContracts3.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
            analyticsFields: X.Joined<XContracts3.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
        ) {
            self.ids = ids
            self.startTime = startTime
            self.endTime = endTime
            self.granularity = granularity
            self.analyticsFields = analyticsFields
        }
    }
}

extension XContracts3.Tweets.Analytics {
    public enum Reply {}
}

extension XContracts3.Tweets.Analytics.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts3.Tweets.Analytics.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Analytics.Request.GetQuery.AnalyticsFields {
    public var description: String { rawValue }
}

extension XContracts3.Tweets.Analytics.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hourly
        case weekly
        case daily
        case total
    }
}

extension XContracts3.Tweets.Analytics.Request.GetQuery {
    public enum AnalyticsFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension XContracts3.Tweets.Analytics.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts3.Tweets.Analytics.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
