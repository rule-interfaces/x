public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditsDepletedProblem: Hashable, Sendable, JSON.Coded {
        public var billingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: String
        public var title: String
        public let type: X.CreditsDepletedProblem.TypeValue
        public var status: Int64?

        public init(billingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: String, title: String, status: Int64? = nil) {
            self.billingUrl = billingUrl
            self.detail = detail
            self.title = title
            self.status = status
            self.type = .httpsApiXCom2ProblemsCreditsDepleted
        }

        private init(billingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: String, title: String, type: X.CreditsDepletedProblem.TypeValue, status: Int64?) {
            self.billingUrl = billingUrl
            self.detail = detail
            self.title = title
            self.type = type
            self.status = status
        }
    }
}

extension X.CreditsDepletedProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.CreditsDepletedProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsCreditsDepleted = "https://api.x.com/2/problems/credits-depleted"
    }
}
