public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Upload {
    public struct Initialize: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media.Upload {
    public var initialize: X.Path.Media.Upload.Initialize { .init(contract: contract) }
}

extension X.Path.Media.Upload.Initialize {
    public func create(
        additionalOwners: [String]? = nil,
        mediaCategory: XContracts2.Media.Upload.Initialize.Request.Create.MediaCategory? = nil,
        mediaType: XContracts2.Media.Upload.Initialize.Request.Create.MediaType? = nil,
        shared: Bool? = nil,
        totalBytes: Int64? = nil
    ) async throws(X.Failure) -> X.InitializeMediaUploadResponse {
        try await self.contract.media.upload.initialize.create(
            XContracts2.Media.Upload.Initialize.Request.Create(additionalOwners: additionalOwners, mediaCategory: mediaCategory, mediaType: mediaType, shared: shared, totalBytes: totalBytes)
        ).body
    }

    public func createReply(
        additionalOwners: [String]? = nil,
        mediaCategory: XContracts2.Media.Upload.Initialize.Request.Create.MediaCategory? = nil,
        mediaType: XContracts2.Media.Upload.Initialize.Request.Create.MediaType? = nil,
        shared: Bool? = nil,
        totalBytes: Int64? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Initialize.Reply.CreateHeaders, X.InitializeMediaUploadResponse> {
        try await self.contract.media.upload.initialize.create(
            XContracts2.Media.Upload.Initialize.Request.Create(additionalOwners: additionalOwners, mediaCategory: mediaCategory, mediaType: mediaType, shared: shared, totalBytes: totalBytes)
        )
    }
}
