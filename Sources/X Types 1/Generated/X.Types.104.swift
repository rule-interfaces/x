public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var clientIp: String?
        public var connectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disconnectReason: String?
        public var disconnectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endpointName: String?
        public var id: String?

        public init(
            clientIp: String? = nil,
            connectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disconnectReason: String? = nil,
            disconnectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endpointName: String? = nil,
            id: String? = nil
        ) {
            self.clientIp = clientIp
            self.connectedAt = connectedAt
            self.disconnectReason = disconnectReason
            self.disconnectedAt = disconnectedAt
            self.endpointName = endpointName
            self.id = id
        }
    }
}
