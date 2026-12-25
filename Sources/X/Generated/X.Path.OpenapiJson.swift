public import JSON

extension X.Path {
    public struct OpenapiJson: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> JSON { try await self.contract.openapiJson.get() }
    }
}
