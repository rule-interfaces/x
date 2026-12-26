public import X_Types_1

extension X.Path {
    public struct News: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var news: X.Path.News { .init(contract: contract) }
}
