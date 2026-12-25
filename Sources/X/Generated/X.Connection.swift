public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var clientIp: String?
        public var connectedAt: String?
        public var disconnectReason: String?
        public var disconnectedAt: String?
        public var endpointName: String?
        public var id: String?

        public init(clientIp: String? = nil, connectedAt: String? = nil, disconnectReason: String? = nil, disconnectedAt: String? = nil, endpointName: String? = nil, id: String? = nil) {
            self.clientIp = clientIp
            self.connectedAt = connectedAt
            self.disconnectReason = disconnectReason
            self.disconnectedAt = disconnectedAt
            self.endpointName = endpointName
            self.id = id
        }
    }
}
