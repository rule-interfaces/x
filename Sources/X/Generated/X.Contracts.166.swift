public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dm: Dm.Interface, Sendable {
        public protocol Interface {
            var block: X.API.Users.Dm.Block { get }
            var unblock: X.API.Users.Dm.Unblock { get }
        }
    }
}

extension X.API.Users.Dm: HTTP.Interface {}
