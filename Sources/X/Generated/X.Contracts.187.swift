public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Account: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> X.GetDeveloperAccountResponse { try await self.contract.account.get().body }
        public func create(metadata: String? = nil) async throws(X.Failure) -> X.EnsureAccountResponse { try await self.contract.account.create(X.API.Account.Request.Create(metadata: metadata)).body }
        public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Account.Reply.GetHeaders, X.GetDeveloperAccountResponse> { try await self.contract.account.get() }
        public func createReply(metadata: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Account.Reply.CreateHeaders, X.EnsureAccountResponse> {
            try await self.contract.account.create(X.API.Account.Request.Create(metadata: metadata))
        }
    }
}
