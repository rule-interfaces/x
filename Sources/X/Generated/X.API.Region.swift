public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Region: Region.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetRegionResponse
        }
    }
}

extension X.API.Region: HTTP.Interface {}

extension X.API.Region.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/region"
    }
}
