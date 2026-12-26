public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadata: Hashable, Sendable, JSON.Coded {
        public var allowDownloadStatus: X.CreateMediaMetadataMetadataAllowDownloadStatus?
        public var altText: X.CreateMediaMetadataMetadataAltText?
        public var audiencePolicy: JSON?
        public var contentExpiration: X.CreateMediaMetadataMetadataContentExpiration?
        public var domainRestrictions: X.CreateMediaMetadataMetadataDomainRestrictions?
        public var foundMediaOrigin: X.CreateMediaMetadataMetadataFoundMediaOrigin?
        public var geoRestrictions: JSON?
        public var managementInfo: X.CreateMediaMetadataMetadataManagementInfo?
        public var previewImage: X.CreateMediaMetadataMetadataPreviewImage?
        public var sensitiveMediaWarning: JSON?
        public var sharedInfo: X.CreateMediaMetadataMetadataSharedInfo?
        public var stickerInfo: X.CreateMediaMetadataMetadataStickerInfo?
        public var uploadSource: X.CreateMediaMetadataMetadataUploadSource?

        public init(
            allowDownloadStatus: X.CreateMediaMetadataMetadataAllowDownloadStatus? = nil,
            altText: X.CreateMediaMetadataMetadataAltText? = nil,
            audiencePolicy: JSON? = nil,
            contentExpiration: X.CreateMediaMetadataMetadataContentExpiration? = nil,
            domainRestrictions: X.CreateMediaMetadataMetadataDomainRestrictions? = nil,
            foundMediaOrigin: X.CreateMediaMetadataMetadataFoundMediaOrigin? = nil,
            geoRestrictions: JSON? = nil,
            managementInfo: X.CreateMediaMetadataMetadataManagementInfo? = nil,
            previewImage: X.CreateMediaMetadataMetadataPreviewImage? = nil,
            sensitiveMediaWarning: JSON? = nil,
            sharedInfo: X.CreateMediaMetadataMetadataSharedInfo? = nil,
            stickerInfo: X.CreateMediaMetadataMetadataStickerInfo? = nil,
            uploadSource: X.CreateMediaMetadataMetadataUploadSource? = nil
        ) {
            self.allowDownloadStatus = allowDownloadStatus
            self.altText = altText
            self.audiencePolicy = audiencePolicy
            self.contentExpiration = contentExpiration
            self.domainRestrictions = domainRestrictions
            self.foundMediaOrigin = foundMediaOrigin
            self.geoRestrictions = geoRestrictions
            self.managementInfo = managementInfo
            self.previewImage = previewImage
            self.sensitiveMediaWarning = sensitiveMediaWarning
            self.sharedInfo = sharedInfo
            self.stickerInfo = stickerInfo
            self.uploadSource = uploadSource
        }
    }
}
