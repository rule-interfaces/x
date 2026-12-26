public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct Library: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media {
    public var library: X.Path.Media.Library { .init(contract: contract) }
}

extension X.Path.Media.Library {
    public func create(
        mediaKey: String,
        description: String? = nil,
        label: String? = nil,
        monetization: X.AddMediaToLibraryMonetization? = nil,
        name: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> X.AddMediaToLibraryResponse {
        try await self.contract.media.library.create(
            XContracts2.Media.Library.Request.Create(mediaKey: mediaKey, description: description, label: label, monetization: monetization, name: name, title: title)
        ).body
    }

    public func createReply(
        mediaKey: String,
        description: String? = nil,
        label: String? = nil,
        monetization: X.AddMediaToLibraryMonetization? = nil,
        name: String? = nil,
        title: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Library.Reply.CreateHeaders, X.AddMediaToLibraryResponse> {
        try await self.contract.media.library.create(
            XContracts2.Media.Library.Request.Create(mediaKey: mediaKey, description: description, label: label, monetization: monetization, name: name, title: title)
        )
    }
}
