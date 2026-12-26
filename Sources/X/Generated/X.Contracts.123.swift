public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct MediaKey: Sendable {
        package let contract: XContracts.API
        package let mediaKey: String
    }
}

extension X.Path.Media {
    public func mediaKey(_ mediaKey: String) -> X.Path.Media.MediaKey { .init(contract: contract, mediaKey: mediaKey) }
}

extension X.Path.Media.MediaKey {
    public func replace(
        description: String? = nil,
        label: String? = nil,
        monetization: X.UpdateMediaInLibraryMonetization? = nil,
        name: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.UpdateMediaInLibraryResponse {
        try await self.contract.media.library.replace(
            mediaKey: self.mediaKey,
            XContracts2.Media.Library.Request.Replace(description: description, label: label, monetization: monetization, name: name, title: title)
        ).body
    }

    public func delete() async throws(X.Failure) -> X.RemoveMediaFromLibraryResponse { try await self.contract.media.library.delete(mediaKey: self.mediaKey).body }

    public func replaceReply(
        description: String? = nil,
        label: String? = nil,
        monetization: X.UpdateMediaInLibraryMonetization? = nil,
        name: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Library.Reply.ReplaceHeaders, X.UpdateMediaInLibraryResponse> {
        try await self.contract.media.library.replace(
            mediaKey: self.mediaKey,
            XContracts2.Media.Library.Request.Replace(description: description, label: label, monetization: monetization, name: name, title: title)
        )
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Library.Reply.DeleteHeaders, X.RemoveMediaFromLibraryResponse> {
        try await self.contract.media.library.delete(mediaKey: self.mediaKey)
    }
}
