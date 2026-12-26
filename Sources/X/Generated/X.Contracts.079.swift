public import X_Types_1

extension X.Path {
    public struct Communities: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var communities: X.Path.Communities { .init(contract: contract) }
}
