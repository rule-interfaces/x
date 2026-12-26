public import X_Types_1

extension X.Path {
    public struct Activity: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var activity: X.Path.Activity { .init(contract: contract) }
}
