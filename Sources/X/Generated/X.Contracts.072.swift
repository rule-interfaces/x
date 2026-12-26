public import X_Types_1

extension X.Path.Chat {
    public struct Media: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat {
    public var media: X.Path.Chat.Media { .init(contract: contract) }
}

extension X.Path.Chat.Media {
    public struct Upload: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat.Media {
    public var upload: X.Path.Chat.Media.Upload { .init(contract: contract) }
}
