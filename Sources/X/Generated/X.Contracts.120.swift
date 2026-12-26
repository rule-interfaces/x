public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct Upload: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media {
    public var upload: X.Path.Media.Upload { .init(contract: contract) }
}

extension X.Path.Media.Upload {
    public func get(mediaId: String, command: String? = nil) async throws(X.Failure) -> X.GetMediaUploadStatusResponse {
        try await self.contract.media.upload.get(XContracts2.Media.Upload.Request.GetQuery(mediaId: mediaId, command: command)).body
    }

    public func create(
        media: HTTP.Body.Multipart.File,
        mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory,
        additionalOwners: String? = nil
    ) async throws(X.Failure) -> X.MediaUploadResponse {
        try await self.contract.media.upload.create(XContracts2.Media.Upload.Request.Create(media: media, mediaCategory: mediaCategory, additionalOwners: additionalOwners)).body
    }

    public func getReply(mediaId: String, command: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.GetHeaders, X.GetMediaUploadStatusResponse> {
        try await self.contract.media.upload.get(XContracts2.Media.Upload.Request.GetQuery(mediaId: mediaId, command: command))
    }

    public func createReply(
        media: HTTP.Body.Multipart.File,
        mediaCategory: XContracts2.Media.Upload.Request.Create.Values.MediaCategory,
        additionalOwners: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.CreateHeaders, X.MediaUploadResponse> {
        try await self.contract.media.upload.create(XContracts2.Media.Upload.Request.Create(media: media, mediaCategory: mediaCategory, additionalOwners: additionalOwners))
    }
}
