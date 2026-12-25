public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Region: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> X.GetRegionResponse { try await self.contract.region.get().body }
        public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Region.Reply.GetHeaders, X.GetRegionResponse> { try await self.contract.region.get() }
    }
}
