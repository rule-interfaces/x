extension X.Path {
    public struct Sources: Sendable {
        let contract: X.API
        public func callAsFunction(_ id: String) -> X.Path.Sources.Item { .init(contract: contract, id: id) }
        public func get() async throws(X.Failure) -> X.ListSourcesResponse { try await self.contract.sources.get() }
        public func create(name: String, region: String) async throws(X.Failure) -> X.CreateSourceResponse {
            try await self.contract.sources.create(X.API.Sources.Request.Create(name: name, region: region))
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var streamKey: X.Path.Sources.Item.StreamKey { .init(contract: contract, id: id) }
            public func get() async throws(X.Failure) -> X.GetSourceResponse { try await self.contract.sources.get(id: self.id) }
            public func replace(name: String) async throws(X.Failure) -> X.UpdateSourceResponse { try await self.contract.sources.replace(id: self.id, X.API.Sources.Request.Replace(name: name)) }
            public func delete() async throws(X.Failure) -> X.DeleteSourceResponse { try await self.contract.sources.delete(id: self.id) }

            public struct StreamKey: Sendable {
                let contract: X.API
                let id: String
                public func get() async throws(X.Failure) -> X.GetSourceStreamKeyResponse { try await self.contract.sources.streamKey.get(id: self.id) }
            }
        }
    }
}
