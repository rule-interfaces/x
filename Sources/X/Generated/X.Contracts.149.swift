public import X_Types_1

extension X.Path {
    public struct Trends: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var trends: X.Path.Trends { .init(contract: contract) }
}

extension X.Path.Trends {
    public struct By: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Trends {
    public var by: X.Path.Trends.By { .init(contract: contract) }
}
