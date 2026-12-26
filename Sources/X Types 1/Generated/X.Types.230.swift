public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DmSenderPhoneRequiredProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public let type: X.DmSenderPhoneRequiredProblem.TypeValue
        public var status: Int64?

        public init(detail: String, title: String, status: Int64? = nil) {
            self.detail = detail
            self.title = title
            self.status = status
            self.type = .httpsApiXCom2ProblemsDmSenderPhoneRequired
        }

        private init(detail: String, title: String, type: X.DmSenderPhoneRequiredProblem.TypeValue, status: Int64?) {
            self.detail = detail
            self.title = title
            self.type = type
            self.status = status
        }
    }
}

extension X.DmSenderPhoneRequiredProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.DmSenderPhoneRequiredProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsDmSenderPhoneRequired = "https://api.x.com/2/problems/dm-sender-phone-required"
    }
}
