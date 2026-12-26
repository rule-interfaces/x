public import X_Types_1

extension X.Path {
    public struct Posts: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var posts: X.Path.Posts { .init(contract: contract) }
}
