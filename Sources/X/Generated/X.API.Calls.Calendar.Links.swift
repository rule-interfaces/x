public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Calls.Calendar {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.ListCallCalendarsResponse
        }
    }
}

extension X.API.Calls.Calendar.Links: HTTP.Interface {}

extension X.API.Calls.Calendar.Links.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/calls/calendar/links"
    }
}
