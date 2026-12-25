public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendMediaUploadResponseData: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinalizeMediaUploadResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAfterSecs: Int64?
        public var image: X.FinalizeMediaUploadResponseDataImage?
        public var mediaKey: String?
        public var processingInfo: X.FinalizeMediaUploadResponseDataProcessingInfo?
        public var size: Int64?
        public var video: X.FinalizeMediaUploadResponseDataVideo?

        public init(
            id: String,
            expiresAfterSecs: Int64? = nil,
            image: X.FinalizeMediaUploadResponseDataImage? = nil,
            mediaKey: String? = nil,
            processingInfo: X.FinalizeMediaUploadResponseDataProcessingInfo? = nil,
            size: Int64? = nil,
            video: X.FinalizeMediaUploadResponseDataVideo? = nil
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
