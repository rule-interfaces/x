extension X.Path {
    public struct Region: Sendable {
        let contract: X.API
        public func get() async throws(X.Failure) -> X.GetRegionResponse { try await self.contract.region.get() }
    }
}
