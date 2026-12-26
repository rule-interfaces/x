public import X_Types_1

extension X.Path {
    public struct Usage: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var usage: X.Path.Usage { .init(contract: contract) }
}
