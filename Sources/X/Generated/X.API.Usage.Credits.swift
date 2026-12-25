public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Usage {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetUsageCreditsResponse
        }
    }
}

extension X.API.Usage.Credits: HTTP.Interface {}

extension X.API.Usage.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/usage/credits"
    }
}
