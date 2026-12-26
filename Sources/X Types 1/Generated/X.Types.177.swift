public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientForbiddenProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var reason: X.ClientForbiddenProblem.Reason
        public var title: String
        public let type: X.ClientForbiddenProblem.TypeValue
        public var clientId: String?
        public var registrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requiredEnrollment: String?
        public var requiredScope: String?
        public var status: Int64?

        public init(
            detail: String,
            reason: X.ClientForbiddenProblem.Reason,
            title: String,
            clientId: String? = nil,
            registrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requiredEnrollment: String? = nil,
            requiredScope: String? = nil,
            status: Int64? = nil
        ) {
            self.detail = detail
            self.reason = reason
            self.title = title
            self.clientId = clientId
            self.registrationUrl = registrationUrl
            self.requiredEnrollment = requiredEnrollment
            self.requiredScope = requiredScope
            self.status = status
            self.type = .httpsApiXCom2ProblemsClientForbidden
        }

        private init(
            detail: String,
            reason: X.ClientForbiddenProblem.Reason,
            title: String,
            type: X.ClientForbiddenProblem.TypeValue,
            clientId: String?,
            registrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            requiredEnrollment: String?,
            requiredScope: String?,
            status: Int64?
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

extension X.ClientForbiddenProblem.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client-not-enrolled": .clientNotEnrolled
            case "user-not-enrolled": .userNotEnrolled
            case "billing-scope-missing": .billingScopeMissing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientNotEnrolled: "client-not-enrolled"
        case .userNotEnrolled: "user-not-enrolled"
        case .billingScopeMissing: "billing-scope-missing"
        case .other(let value): value
        }
    }
}

extension X.ClientForbiddenProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.ClientForbiddenProblem {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientNotEnrolled
        case userNotEnrolled
        case billingScopeMissing
        case other(String)
    }
}

extension X.ClientForbiddenProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsClientForbidden = "https://api.x.com/2/problems/client-forbidden"
    }
}
