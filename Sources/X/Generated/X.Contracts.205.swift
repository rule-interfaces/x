public import HTTP
public import HTTP_Router_Reply
public import JSON

extension X.Path {
    public struct OpenapiJson: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> JSON { try await self.contract.openapiJson.get().body }
        public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.OpenapiJson.Reply.GetHeaders, JSON> { try await self.contract.openapiJson.get() }
    }
}
