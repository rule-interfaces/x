public import X_Types_1

extension X.Path.Notes {
    public struct Search: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Notes {
    public var search: X.Path.Notes.Search { .init(contract: contract) }
}
