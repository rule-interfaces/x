public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenapiJson: OpenapiJson.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> JSON
        }
    }
}

extension X.API.OpenapiJson: HTTP.Interface {}

extension X.API.OpenapiJson.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/openapi.json"
    }
}
