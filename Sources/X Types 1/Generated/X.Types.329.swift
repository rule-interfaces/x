public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaUploadStatusResponseDataVideo: Hashable, Sendable, JSON.Coded {
        public var videoType: String?

        public init(videoType: String? = nil) {
            self.videoType = videoType
        }
    }
}
