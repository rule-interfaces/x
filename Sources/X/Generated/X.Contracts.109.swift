public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path {
    public struct Media: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var media: X.Path.Media { .init(contract: contract) }
}

extension X.Path.Media {
    public func get(mediaKeys: X.Joined<String>, mediaFields: X.Joined<XContracts2.Media.Request.GetQuery.MediaFields>? = nil) async throws(X.Failure) -> X.GetMediaByMediaKeysResponse {
        try await self.contract.media.get(XContracts2.Media.Request.GetQuery(mediaKeys: mediaKeys, mediaFields: mediaFields)).body
    }

    public func getReply(
        mediaKeys: X.Joined<String>,
        mediaFields: X.Joined<XContracts2.Media.Request.GetQuery.MediaFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Reply.GetQueryHeaders, X.GetMediaByMediaKeysResponse> {
        try await self.contract.media.get(XContracts2.Media.Request.GetQuery(mediaKeys: mediaKeys, mediaFields: mediaFields))
    }
}
