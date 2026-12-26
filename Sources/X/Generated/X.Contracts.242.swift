public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct MediaKey: Sendable {
        package let contract: XContracts.API
        package let mediaKey: String
    }
}

extension X.Path {
    public func mediaKey(_ mediaKey: String) -> X.Path.MediaKey { .init(contract: contract, mediaKey: mediaKey) }
}

extension X.Path.MediaKey {
    public func get(mediaFields: X.Joined<XContracts2.Media.Request.GetMediaKeyQuery.MediaFields>? = nil) async throws(X.Failure) -> X.GetMediaByMediaKeyResponse {
        try await self.contract.media.get(mediaKey: self.mediaKey, XContracts2.Media.Request.GetMediaKeyQuery(mediaFields: mediaFields)).body
    }

    public func getReply(
        mediaFields: X.Joined<XContracts2.Media.Request.GetMediaKeyQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Reply.GetMediaKeyHeaders, X.GetMediaByMediaKeyResponse> {
        try await self.contract.media.get(mediaKey: self.mediaKey, XContracts2.Media.Request.GetMediaKeyQuery(mediaFields: mediaFields))
    }
}
