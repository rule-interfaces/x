public import X_Types_1

extension X.Path.Calls {
    public struct Calendar: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Calls {
    public var calendar: X.Path.Calls.Calendar { .init(contract: contract) }
}
