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

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Media.Analytics.Request.GetQuery) async throws(X.Failure) -> X.GetMediaAnalyticsResponse
        }
    }
}

extension X.API.Media.Analytics: HTTP.Interface {}

extension X.API.Media.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/analytics"
        HTTP.Query.form(X.API.Media.Analytics.Request.GetQuery.self)
    }
}

extension X.API.Media.Analytics {
    public enum Request {}
}

extension X.API.Media.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mediaKeys: X.Joined<String>
        public var startTime: String
        public var endTime: String
        public var granularity: X.API.Media.Analytics.Request.GetQuery.Granularity?
        @Named("media_analytics.fields")
        public var mediaAnalyticsFields: X.Joined<X.API.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>?

        public init(
            mediaKeys: X.Joined<String>,
            startTime: String,
            endTime: String,
            granularity: X.API.Media.Analytics.Request.GetQuery.Granularity? = nil,
            mediaAnalyticsFields: X.Joined<X.API.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>? = nil
        ) {
            self.mediaKeys = mediaKeys
            self.startTime = startTime
            self.endTime = endTime
            self.granularity = granularity
            self.mediaAnalyticsFields = mediaAnalyticsFields
        }
    }
}

extension X.API.Media.Analytics.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded {
        case hourly
        case daily
        case total
    }
}

extension X.API.Media.Analytics.Request.GetQuery {
    public enum MediaAnalyticsFields: String, Hashable, Sendable, Form.Coded {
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
