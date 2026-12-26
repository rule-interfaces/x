public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import X_Types
public import X_Types_1

extension XContracts2.Likes.Compliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts2.Likes.Compliance.Stream.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Likes.Compliance.Stream.Reply.GetHeaders, X.StreamLikesComplianceResponse>
        }
    }
}

extension XContracts2.Likes.Compliance.Stream: HTTP.Interface {}

extension XContracts2.Likes.Compliance.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/likes/compliance/stream"
        HTTP.Query.form(XContracts2.Likes.Compliance.Stream.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Likes.Compliance.Stream.Reply.GetHeaders>, HTTP.Reply.JSON<X.StreamLikesComplianceResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Likes.Compliance.Stream.Reply.GetHeaders.self), HTTP.Reply.JSON(X.StreamLikesComplianceResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Likes.Compliance.Stream {
    public enum Request {}
}

extension XContracts2.Likes.Compliance.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var backfillMinutes: Int32?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(backfillMinutes: Int32? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.backfillMinutes = backfillMinutes
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension XContracts2.Likes.Compliance.Stream {
    public enum Reply {}
}

extension XContracts2.Likes.Compliance.Stream.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Likes.Compliance.Stream.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Likes.Compliance.Stream.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
