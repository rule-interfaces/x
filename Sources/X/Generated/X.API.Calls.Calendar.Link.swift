public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Calls.Calendar {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Calls.Calendar.Link.Request.Create) async throws(X.Failure) -> X.LinkCallCalendarResponse
            func delete(_ query: X.API.Calls.Calendar.Link.Request.DeleteQuery) async throws(X.Failure) -> X.UnlinkCallCalendarResponse
        }
    }
}

extension X.API.Calls.Calendar.Link: HTTP.Interface {}

extension X.API.Calls.Calendar.Link.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/calls/calendar/link"
        HTTP.Body.json(X.API.Calls.Calendar.Link.Request.Create.self)
    }
}

extension X.API.Calls.Calendar.Link.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/calls/calendar/link"
        HTTP.Query.form(X.API.Calls.Calendar.Link.Request.DeleteQuery.self)
    }
}

extension X.API.Calls.Calendar.Link {
    public enum Request {}
}

extension X.API.Calls.Calendar.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: X.API.Calls.Calendar.Link.Request.Create.Provider

        public init(provider: X.API.Calls.Calendar.Link.Request.Create.Provider) {
            self.provider = provider
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var provider: X.API.Calls.Calendar.Link.Request.DeleteQuery.Provider
        public var linkId: String?

        public init(provider: X.API.Calls.Calendar.Link.Request.DeleteQuery.Provider, linkId: String? = nil) {
            self.provider = provider
            self.linkId = linkId
        }
    }
}

extension X.API.Calls.Calendar.Link.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case google
        case outlook
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "google": .google
                case "outlook": .outlook
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .google: "google"
            case .outlook: "outlook"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Calls.Calendar.Link.Request.DeleteQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded {
        case google
        case outlook
    }
}
