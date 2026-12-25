public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhooksStreamLinkResponseData: Hashable, Sendable, JSON.Coded {
        public var provisioned: Bool

        public init(provisioned: Bool) {
            self.provisioned = provisioned
        }
    }
}
