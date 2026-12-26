public import X_Types_1

extension X.Path.Spaces {
    public struct By: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Spaces {
    public var by: X.Path.Spaces.By { .init(contract: contract) }
}
