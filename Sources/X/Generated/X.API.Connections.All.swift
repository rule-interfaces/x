public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Connections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func delete() async throws(X.Failure) -> X.DeleteAllConnectionsResponse
        }
    }
}

extension X.API.Connections.All: HTTP.Interface {}

extension X.API.Connections.All.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/connections/all"
    }
}
