public import X_Types_1

extension X {
    public struct Path: Sendable {
        package let contract: XContracts.API

        public init(_ api: XContracts.API) { contract = api }
    }
}
