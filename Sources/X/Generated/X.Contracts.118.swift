public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media {
    public struct Metadata: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media {
    public var metadata: X.Path.Media.Metadata { .init(contract: contract) }
}

extension X.Path.Media.Metadata {
    public func create(id: String, metadata: X.CreateMediaMetadataMetadata) async throws(X.Failure) -> X.CreateMediaMetadataResponse {
        try await self.contract.media.metadata.create(XContracts2.Media.Metadata.Request.Create(id: id, metadata: metadata)).body
    }

    public func createReply(
        id: String,
        metadata: X.CreateMediaMetadataMetadata
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Metadata.Reply.CreateHeaders, X.CreateMediaMetadataResponse> {
        try await self.contract.media.metadata.create(XContracts2.Media.Metadata.Request.Create(id: id, metadata: metadata))
    }
}
