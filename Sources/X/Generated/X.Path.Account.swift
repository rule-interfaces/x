extension X.Path {
    public struct Account: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> X.GetDeveloperAccountResponse { try await self.contract.account.get() }
        public func create(metadata: String? = nil) async throws(X.Failure) -> X.EnsureAccountResponse { try await self.contract.account.create(X.API.Account.Request.Create(metadata: metadata)) }
    }
}
