public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Media.Metadata.Request.Create) async throws(X.Failure) -> X.CreateMediaMetadataResponse
        }
    }
}

extension X.API.Media.Metadata: HTTP.Interface {}

extension X.API.Media.Metadata.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/metadata"
        HTTP.Body.json(X.API.Media.Metadata.Request.Create.self)
    }
}

extension X.API.Media.Metadata {
    public enum Request {}
}

extension X.API.Media.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var metadata: X.CreateMediaMetadataMetadata

        public init(id: String, metadata: X.CreateMediaMetadataMetadata) {
            self.id = id
            self.metadata = metadata
        }
    }
}
