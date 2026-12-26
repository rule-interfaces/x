public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidRequestProblem: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var title: String
        public let type: X.InvalidRequestProblem.TypeValue
        public var errors: [X.InvalidRequestProblem.Errors]?
        public var parameter: String?
        public var status: Int64?
        public var value: String?

        public init(detail: String, title: String, errors: [X.InvalidRequestProblem.Errors]? = nil, parameter: String? = nil, status: Int64? = nil, value: String? = nil) {
            self.detail = detail
            self.title = title
            self.errors = errors
            self.parameter = parameter
            self.status = status
            self.value = value
            self.type = .httpsApiXCom2ProblemsInvalidRequest
        }

        private init(detail: String, title: String, type: X.InvalidRequestProblem.TypeValue, errors: [X.InvalidRequestProblem.Errors]?, parameter: String?, status: Int64?, value: String?) {
            self.detail = detail
            self.title = title
            self.type = type
            self.errors = errors
            self.parameter = parameter
            self.status = status
            self.value = value
        }
    }
}

extension X.InvalidRequestProblem.TypeValue {
    public var description: String { rawValue }
}

extension X.InvalidRequestProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var parameters: [String: [String]]?

        public init(message: String, parameters: [String: [String]]? = nil) {
            self.message = message
            self.parameters = parameters
        }
    }
}

extension X.InvalidRequestProblem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpsApiXCom2ProblemsInvalidRequest = "https://api.x.com/2/problems/invalid-request"
    }
}
