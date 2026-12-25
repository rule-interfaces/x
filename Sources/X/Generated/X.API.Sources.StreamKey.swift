public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Sources {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StreamKey: StreamKey.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(X.Failure) -> X.GetSourceStreamKeyResponse
        }
    }
}

extension X.API.Sources.StreamKey: HTTP.Interface {}

extension X.API.Sources.StreamKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/sources"
        \.id
        "stream_key"
    }
}
