public import X_Types_1

extension X.Path {
    public struct Articles: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var articles: X.Path.Articles { .init(contract: contract) }
}
