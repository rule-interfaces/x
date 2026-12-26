public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Upload {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Media.Upload {
    public func callAsFunction(_ id: String) -> X.Path.Media.Upload.Item { .init(contract: contract, id: id) }
}

extension X.Path.Media.Upload.Item {
    public func append(media: HTTP.Body.Multipart.File, segmentIndex: Int64) async throws(X.Failure) -> X.AppendMediaUploadResponse {
        try await self.contract.media.upload.append(id: self.id, XContracts2.Media.Upload.Request.Append(media: media, segmentIndex: segmentIndex)).body
    }

    public func finalize() async throws(X.Failure) -> X.FinalizeMediaUploadResponse { try await self.contract.media.upload.finalize(id: self.id).body }

    public func appendReply(
        media: HTTP.Body.Multipart.File,
        segmentIndex: Int64
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.AppendHeaders, X.AppendMediaUploadResponse> {
        try await self.contract.media.upload.append(id: self.id, XContracts2.Media.Upload.Request.Append(media: media, segmentIndex: segmentIndex))
    }

    public func finalizeReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Reply.FinalizeHeaders, X.FinalizeMediaUploadResponse> {
        try await self.contract.media.upload.finalize(id: self.id)
    }
}
