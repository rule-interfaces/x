public import X_Types_1

extension X.Path.Users.Item {
    public struct Timelines: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Users.Item {
    public var timelines: X.Path.Users.Item.Timelines { .init(contract: contract, id: id) }
}
