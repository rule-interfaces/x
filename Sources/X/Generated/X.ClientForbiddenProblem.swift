public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientForbiddenProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var reason: X.ClientForbiddenProblem.Reason
        public var title: String
        public var type: String
        public var clientId: String?
        public var registrationUrl: String?
        public var requiredEnrollment: String?
        public var requiredScope: String?
        public var status: Int64?

        public init(
            detail: String,
            reason: X.ClientForbiddenProblem.Reason,
            title: String,
            type: String,
            clientId: String? = nil,
            registrationUrl: String? = nil,
            requiredEnrollment: String? = nil,
            requiredScope: String? = nil,
            status: Int64? = nil
        ) {
            self.detail = detail
            self.reason = reason
            self.title = title
            self.type = type
            self.clientId = clientId
            self.registrationUrl = registrationUrl
            self.requiredEnrollment = requiredEnrollment
            self.requiredScope = requiredScope
            self.status = status
        }
    }
}

extension X.ClientForbiddenProblem {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case clientNotEnrolled
        case userNotEnrolled
        case billingScopeMissing
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client-not-enrolled": .clientNotEnrolled
                case "user-not-enrolled": .userNotEnrolled
                case "billing-scope-missing": .billingScopeMissing
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .clientNotEnrolled: "client-not-enrolled"
            case .userNotEnrolled: "user-not-enrolled"
            case .billingScopeMissing: "billing-scope-missing"
            case .other(let value): value
            }
        }
    }
}
