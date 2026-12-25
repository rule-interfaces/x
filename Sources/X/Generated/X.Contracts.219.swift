public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct MediaKey: Sendable {
        let contract: X.API
        let mediaKey: String
        public func get(mediaFields: X.Joined<X.API.Media.Request.GetMediaKeyQuery.MediaFields>? = nil) async throws(X.Failure) -> X.GetMediaByMediaKeyResponse {
            try await self.contract.media.get(mediaKey: self.mediaKey, X.API.Media.Request.GetMediaKeyQuery(mediaFields: mediaFields)).body
        }
        public func getReply(
            mediaFields: X.Joined<X.API.Media.Request.GetMediaKeyQuery.MediaFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Reply.GetMediaKeyHeaders, X.GetMediaByMediaKeyResponse> {
            try await self.contract.media.get(mediaKey: self.mediaKey, X.API.Media.Request.GetMediaKeyQuery(mediaFields: mediaFields))
        }
    }
}
