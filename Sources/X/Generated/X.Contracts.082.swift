public import X_Types_1

extension X.Path {
    public struct Compliance: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var compliance: X.Path.Compliance { .init(contract: contract) }
}
