public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaUploadResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAfterSecs: Int64?
        public var image: X.MediaUploadResponseDataImage?
        public var mediaKey: String?
        public var processingInfo: X.MediaUploadResponseDataProcessingInfo?
        public var size: Int64?
        public var video: X.MediaUploadResponseDataVideo?

        public init(
            id: String,
            expiresAfterSecs: Int64? = nil,
            image: X.MediaUploadResponseDataImage? = nil,
            mediaKey: String? = nil,
            processingInfo: X.MediaUploadResponseDataProcessingInfo? = nil,
            size: Int64? = nil,
            video: X.MediaUploadResponseDataVideo? = nil
        ) {
            self.id = id
            self.expiresAfterSecs = expiresAfterSecs
            self.image = image
            self.mediaKey = mediaKey
            self.processingInfo = processingInfo
            self.size = size
            self.video = video
        }
    }
}
