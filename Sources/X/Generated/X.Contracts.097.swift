public import X_Types_1

extension X.Path {
    public struct Likes: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path {
    public var likes: X.Path.Likes { .init(contract: contract) }
}

extension X.Path.Likes {
    public struct Compliance: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Likes {
    public var compliance: X.Path.Likes.Compliance { .init(contract: contract) }
}
