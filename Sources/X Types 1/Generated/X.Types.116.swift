public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaAnalytics: Hashable, Sendable, JSON.Coded {
        public var ctaUrlClicks: Int64?
        public var ctaWatchClicks: Int64?
        public var mediaKey: String?
        public var playFromTap: Int64?
        public var playback25: Int64?
        public var playback50: Int64?
        public var playback75: Int64?
        public var playbackComplete: Int64?
        public var playbackStart: Int64?
        public var timestamp: String?
        public var timestampedMetrics: [X.MediaAnalytics.TimestampedMetrics]?
        public var videoViews: Int64?
        public var watchTimeMs: Int64?

        public init(
            ctaUrlClicks: Int64? = nil,
            ctaWatchClicks: Int64? = nil,
            mediaKey: String? = nil,
            playFromTap: Int64? = nil,
            playback25: Int64? = nil,
            playback50: Int64? = nil,
            playback75: Int64? = nil,
            playbackComplete: Int64? = nil,
            playbackStart: Int64? = nil,
            timestamp: String? = nil,
            timestampedMetrics: [X.MediaAnalytics.TimestampedMetrics]? = nil,
            videoViews: Int64? = nil,
            watchTimeMs: Int64? = nil
        ) {
            self.ctaUrlClicks = ctaUrlClicks
            self.ctaWatchClicks = ctaWatchClicks
            self.mediaKey = mediaKey
            self.playFromTap = playFromTap
            self.playback25 = playback25
            self.playback50 = playback50
            self.playback75 = playback75
            self.playbackComplete = playbackComplete
            self.playbackStart = playbackStart
            self.timestamp = timestamp
            self.timestampedMetrics = timestampedMetrics
            self.videoViews = videoViews
            self.watchTimeMs = watchTimeMs
        }
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.CtaUrlClicks {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.CtaWatchClicks {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.PlayFromTap {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.Playback25 {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.Playback50 {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.Playback75 {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackComplete {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackStart {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.VideoViews {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics.WatchTimeMs {
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum CtaUrlClicks: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum CtaWatchClicks: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum PlayFromTap: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum Playback25: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum Playback50: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum Playback75: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum PlaybackComplete: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum PlaybackStart: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum VideoViews: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics.Metrics {
    public enum WatchTimeMs: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension X.MediaAnalytics.TimestampedMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var ctaUrlClicks: X.MediaAnalytics.TimestampedMetrics.Metrics.CtaUrlClicks?
        public var ctaWatchClicks: X.MediaAnalytics.TimestampedMetrics.Metrics.CtaWatchClicks?
        public var playFromTap: X.MediaAnalytics.TimestampedMetrics.Metrics.PlayFromTap?
        public var playback25: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback25?
        public var playback50: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback50?
        public var playback75: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback75?
        public var playbackComplete: X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackComplete?
        public var playbackStart: X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackStart?
        public var videoViews: X.MediaAnalytics.TimestampedMetrics.Metrics.VideoViews?
        public var watchTimeMs: X.MediaAnalytics.TimestampedMetrics.Metrics.WatchTimeMs?

        public init(
            ctaUrlClicks: X.MediaAnalytics.TimestampedMetrics.Metrics.CtaUrlClicks? = nil,
            ctaWatchClicks: X.MediaAnalytics.TimestampedMetrics.Metrics.CtaWatchClicks? = nil,
            playFromTap: X.MediaAnalytics.TimestampedMetrics.Metrics.PlayFromTap? = nil,
            playback25: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback25? = nil,
            playback50: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback50? = nil,
            playback75: X.MediaAnalytics.TimestampedMetrics.Metrics.Playback75? = nil,
            playbackComplete: X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackComplete? = nil,
            playbackStart: X.MediaAnalytics.TimestampedMetrics.Metrics.PlaybackStart? = nil,
            videoViews: X.MediaAnalytics.TimestampedMetrics.Metrics.VideoViews? = nil,
            watchTimeMs: X.MediaAnalytics.TimestampedMetrics.Metrics.WatchTimeMs? = nil
        ) {
            self.ctaUrlClicks = ctaUrlClicks
            self.ctaWatchClicks = ctaWatchClicks
            self.playFromTap = playFromTap
            self.playback25 = playback25
            self.playback50 = playback50
            self.playback75 = playback75
            self.playbackComplete = playbackComplete
            self.playbackStart = playbackStart
            self.videoViews = videoViews
            self.watchTimeMs = watchTimeMs
        }
    }
}

extension X.MediaAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimestampedMetrics: Hashable, Sendable, JSON.Coded {
        public var metrics: X.MediaAnalytics.TimestampedMetrics.Metrics?
        public var timestamp: String?

        public init(metrics: X.MediaAnalytics.TimestampedMetrics.Metrics? = nil, timestamp: String? = nil) {
            self.metrics = metrics
            self.timestamp = timestamp
        }
    }
}
