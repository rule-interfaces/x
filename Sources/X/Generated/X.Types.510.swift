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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaUploadResponseDataImage: Hashable, Sendable, JSON.Coded {
        public var h: Int64?
        public var imageType: String?
        public var w: Int64?

        public init(h: Int64? = nil, imageType: String? = nil, w: Int64? = nil) {
            self.h = h
            self.imageType = imageType
            self.w = w
        }
    }
}
