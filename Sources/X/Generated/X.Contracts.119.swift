public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct Subtitles: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media {
    public var subtitles: X.Path.Media.Subtitles { .init(contract: contract) }
}

extension X.Path.Media.Subtitles {
    public func create(
        id: String,
        mediaCategory: XContracts2.Media.Subtitles.Request.Create.MediaCategory,
        subtitles: X.CreateMediaSubtitlesSubtitles
    ) async throws(X.Failure) -> X.CreateMediaSubtitlesResponse {
        try await self.contract.media.subtitles.create(XContracts2.Media.Subtitles.Request.Create(id: id, mediaCategory: mediaCategory, subtitles: subtitles)).body
    }

    public func delete(id: String, languageCode: String, mediaCategory: String) async throws(X.Failure) -> X.DeleteMediaSubtitlesResponse {
        try await self.contract.media.subtitles.delete(XContracts2.Media.Subtitles.Request.Delete(id: id, languageCode: languageCode, mediaCategory: mediaCategory)).body
    }

    public func createReply(
        id: String,
        mediaCategory: XContracts2.Media.Subtitles.Request.Create.MediaCategory,
        subtitles: X.CreateMediaSubtitlesSubtitles
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Subtitles.Reply.CreateHeaders, X.CreateMediaSubtitlesResponse> {
        try await self.contract.media.subtitles.create(XContracts2.Media.Subtitles.Request.Create(id: id, mediaCategory: mediaCategory, subtitles: subtitles))
    }

    public func deleteReply(
        id: String,
        languageCode: String,
        mediaCategory: String
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Subtitles.Reply.DeleteHeaders, X.DeleteMediaSubtitlesResponse> {
        try await self.contract.media.subtitles.delete(XContracts2.Media.Subtitles.Request.Delete(id: id, languageCode: languageCode, mediaCategory: mediaCategory))
    }
}
