public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaUploadStatusResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAfterSecs: Int64?
        public var image: X.GetMediaUploadStatusResponseDataImage?
        public var mediaKey: String?
        public var processingInfo: X.GetMediaUploadStatusResponseDataProcessingInfo?
        public var size: Int64?
        public var video: X.GetMediaUploadStatusResponseDataVideo?

        public init(
            id: String,
            expiresAfterSecs: Int64? = nil,
            image: X.GetMediaUploadStatusResponseDataImage? = nil,
            mediaKey: String? = nil,
            processingInfo: X.GetMediaUploadStatusResponseDataProcessingInfo? = nil,
            size: Int64? = nil,
            video: X.GetMediaUploadStatusResponseDataVideo? = nil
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
