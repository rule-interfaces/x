import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaOrganicMetrics: Hashable, Sendable, JSON.Coded {
        public var ctaUrlClickCount: Int64?
        public var ctaWatchClickCount: Int64?
        @Named("playback_0_count")
        public var playback0Count: Int64?
        @Named("playback_100_count")
        public var playback100Count: Int64?
        @Named("playback_25_count")
        public var playback25Count: Int64?
        @Named("playback_50_count")
        public var playback50Count: Int64?
        @Named("playback_75_count")
        public var playback75Count: Int64?
        public var viewCount: Int64?
        public var watchTimeMs: Int64?

        public init(
            ctaUrlClickCount: Int64? = nil,
            ctaWatchClickCount: Int64? = nil,
            playback0Count: Int64? = nil,
            playback100Count: Int64? = nil,
            playback25Count: Int64? = nil,
            playback50Count: Int64? = nil,
            playback75Count: Int64? = nil,
            viewCount: Int64? = nil,
            watchTimeMs: Int64? = nil
        ) {
            self.ctaUrlClickCount = ctaUrlClickCount
            self.ctaWatchClickCount = ctaWatchClickCount
            self.playback0Count = playback0Count
            self.playback100Count = playback100Count
            self.playback25Count = playback25Count
            self.playback50Count = playback50Count
            self.playback75Count = playback75Count
            self.viewCount = viewCount
            self.watchTimeMs = watchTimeMs
        }
    }
}
