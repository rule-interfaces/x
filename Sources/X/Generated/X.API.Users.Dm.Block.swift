public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Users.Dm {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Block: Block.Interface, Sendable {
        public protocol Interface {
            func create(id: String) async throws(X.Failure) -> X.BlockUsersDmsResponse
        }
    }
}

extension X.API.Users.Dm.Block: HTTP.Interface {}

extension X.API.Users.Dm.Block.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users"
        \.id
        "dm/block"
    }
}
