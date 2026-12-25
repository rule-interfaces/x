public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Users.Compliance {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Users.Compliance.Stream.Request.GetQuery) async throws(X.Failure) -> X.StreamUsersComplianceResponse
        }
    }
}

extension X.API.Users.Compliance.Stream: HTTP.Interface {}

extension X.API.Users.Compliance.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/users/compliance/stream"
        HTTP.Query.form(X.API.Users.Compliance.Stream.Request.GetQuery.self)
    }
}

extension X.API.Users.Compliance.Stream {
    public enum Request {}
}

extension X.API.Users.Compliance.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var partition: Int64
        public var backfillMinutes: Int64?
        public var startTime: String?
        public var endTime: String?

        public init(partition: Int64, backfillMinutes: Int64? = nil, startTime: String? = nil, endTime: String? = nil) {
            self.partition = partition
            self.backfillMinutes = backfillMinutes
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
