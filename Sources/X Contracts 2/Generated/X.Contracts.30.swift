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

extension XContracts2.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XContracts2.Media.Analytics.Request.GetQuery) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Analytics.Reply.GetHeaders, X.GetMediaAnalyticsResponse>
        }
    }
}

extension XContracts2.Media.Analytics: HTTP.Interface {}

extension XContracts2.Media.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/analytics"
        HTTP.Query.form(XContracts2.Media.Analytics.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Analytics.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetMediaAnalyticsResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Analytics.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetMediaAnalyticsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Analytics {
    public enum Request {}
}

extension XContracts2.Media.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mediaKeys: X.Joined<String>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var granularity: XContracts2.Media.Analytics.Request.GetQuery.Granularity?
        @Named("media_analytics.fields")
        public var mediaAnalyticsFields: X.Joined<XContracts2.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>?

        public init(
            mediaKeys: X.Joined<String>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            granularity: XContracts2.Media.Analytics.Request.GetQuery.Granularity? = nil,
            mediaAnalyticsFields: X.Joined<XContracts2.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>? = nil
        ) {
            self.mediaKeys = mediaKeys
            self.startTime = startTime
            self.endTime = endTime
            self.granularity = granularity
            self.mediaAnalyticsFields = mediaAnalyticsFields
        }
    }
}

extension XContracts2.Media.Analytics {
    public enum Reply {}
}

extension XContracts2.Media.Analytics.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Analytics.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension XContracts2.Media.Analytics.Request.GetQuery.MediaAnalyticsFields {
    public var description: String { rawValue }
}

extension XContracts2.Media.Analytics.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hourly
        case daily
        case total
    }
}

extension XContracts2.Media.Analytics.Request.GetQuery {
    public enum MediaAnalyticsFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ctaUrlClicks = "cta_url_clicks"
        case ctaWatchClicks = "cta_watch_clicks"
        case mediaKey = "media_key"
        case playFromTap = "play_from_tap"
        case playback25
        case playback50
        case playback75
        case playbackComplete = "playback_complete"
        case playbackStart = "playback_start"
        case timestamp
        case timestampedMetrics = "timestamped_metrics"
        case videoViews = "video_views"
        case watchTimeMs = "watch_time_ms"
    }
}

extension XContracts2.Media.Analytics.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Analytics.Reply.GetHeaders {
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
