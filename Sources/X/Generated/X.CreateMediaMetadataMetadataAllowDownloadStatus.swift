public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataAllowDownloadStatus: Hashable, Sendable, JSON.Coded {
        public var allowDownload: Bool?

        public init(allowDownload: Bool? = nil) {
            self.allowDownload = allowDownload
        }
    }
}
